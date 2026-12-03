import 'dart:convert';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'referral_attribution_service.dart';
import 'referral_config.dart';

/// Outcome of a redemption attempt. [code] is 'ok' on success; other codes map
/// to user-facing messages in the UI layer.
class ReferralRedeemResult {
  const ReferralRedeemResult(this.ok, this.code, [this.message]);
  final bool ok;
  final String code;
  final String? message;

  static const ReferralRedeemResult success =
      ReferralRedeemResult(true, 'ok');
}

/// Player Referral Program — Firebase Spark-plan compatible (NO Cloud
/// Functions). Security is split-ownership:
///
///  • Firestore **rules** enforce *who can write what*: an invitee writes their
///    own membership + qualification row; immutable lock documents
///    (`referral_redemptions/{uid}`, `referral_devices/{hash}`) enforce
///    one-redemption-per-UID and one-redemption-per-device; self-referral is
///    blocked (`inviterUid != auth.uid`).
///  • The invitee marks themselves qualified (`qualified: true`) the moment they
///    clear Tier 0 — the inviter can only READ that, never forge it.
///  • ZCoin **payouts** are credited locally (the wallet is client-side on
///    Spark), guarded by an account-wide paid-UID set here + a per-save
///    idempotency set in GameState, and hard-capped at
///    [ReferralConfig.maxRewardedReferrals].
///
/// Everything is best-effort: network failures are swallowed so referrals never
/// block normal play.
class ReferralService {
  ReferralService({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
    ReferralAttributionService attribution = const ReferralAttributionService(),
  })  : _db = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance,
        _attribution = attribution;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;
  final ReferralAttributionService _attribution;

  // ── SharedPreferences keys (all account/device-wide, NOT per save slot) ──────
  static const _kMyCode          = 'ref_my_code';
  static const _kDeviceId        = 'ref_device_id';
  static const _kFirstLaunchMs   = 'ref_first_launch_ms';
  static const _kInstallChecked  = 'ref_install_checked';
  static const _kRedeemed        = 'ref_redeemed';
  static const _kRedeemedCode    = 'ref_redeemed_code';
  static const _kQualifiedSynced = 'ref_qualified_synced';
  static const _kWelcomeClaimed  = 'ref_welcome_claimed';
  static const _kPaidUids        = 'ref_paid_uids';

  SharedPreferences? _prefs;
  Future<SharedPreferences> get _p async =>
      _prefs ??= await SharedPreferences.getInstance();

  // ── Collections ──────────────────────────────────────────────────────────
  CollectionReference<Map<String, dynamic>> get _codes =>
      _db.collection('referral_codes');
  CollectionReference<Map<String, dynamic>> get _redemptions =>
      _db.collection('referral_redemptions');
  CollectionReference<Map<String, dynamic>> get _devices =>
      _db.collection('referral_devices');

  // ──────────────────────────────────────────────────────────────────────────
  // Lifecycle
  // ──────────────────────────────────────────────────────────────────────────

  /// Ensure an anonymous auth session, record first-launch time, mint a stable
  /// device id, and publish this player's own referral code. Safe to call
  /// repeatedly — each step is a no-op once done.
  Future<void> init() async {
    final prefs = await _p;
    if (!prefs.containsKey(_kFirstLaunchMs)) {
      await prefs.setInt(
          _kFirstLaunchMs, DateTime.now().millisecondsSinceEpoch);
    }
    await _ensureSignedIn();
    await _ensureDeviceId();
    await ensureMyCode();
  }

  Future<String?> _ensureSignedIn() async {
    try {
      if (_auth.currentUser == null) {
        await _auth.signInAnonymously();
      }
      return _auth.currentUser?.uid;
    } catch (_) {
      return null;
    }
  }

  String? get _uid {
    try {
      return _auth.currentUser?.uid;
    } catch (_) {
      return null;
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Device identity (anti-abuse)
  // ──────────────────────────────────────────────────────────────────────────

  /// A stable per-install id, minted once and persisted. NOTE: this resets on
  /// reinstall — it is not the hardware SSAID (which needs a platform channel on
  /// Spark). Combined with the immutable device-lock document it still enforces
  /// one redemption per install, which blocks the common re-redeem abuse.
  Future<String> _ensureDeviceId() async {
    final prefs = await _p;
    var id = prefs.getString(_kDeviceId);
    if (id == null || id.isEmpty) {
      final rnd = Random.secure();
      final bytes = List<int>.generate(16, (_) => rnd.nextInt(256));
      id = base64Url.encode(bytes);
      await prefs.setString(_kDeviceId, id);
    }
    return id;
  }

  /// SHA-256 of the device id — what gets written to Firestore (never the raw id).
  Future<String> deviceHash() async {
    final id = await _ensureDeviceId();
    return sha256.convert(utf8.encode(id)).toString();
  }

  // ──────────────────────────────────────────────────────────────────────────
  // This player's own code + share link
  // ──────────────────────────────────────────────────────────────────────────

  String? get myCode => _prefs?.getString(_kMyCode);

  String _generateCode() {
    final rnd = Random.secure();
    final body = List.generate(
      ReferralConfig.codeBodyLength,
      (_) => ReferralConfig.codeAlphabet[
          rnd.nextInt(ReferralConfig.codeAlphabet.length)],
    ).join();
    return '${ReferralConfig.codePrefix}$body';
  }

  /// Returns this player's referral code, creating + publishing it on first call.
  /// Retries on the (astronomically unlikely) collision — a `create` onto an
  /// existing code doc is denied by rules, so we just try another code.
  Future<String?> ensureMyCode() async {
    final prefs = await _p;
    final existing = prefs.getString(_kMyCode);
    if (existing != null && ReferralConfig.isValidCode(existing)) {
      return existing;
    }
    final uid = await _ensureSignedIn();
    if (uid == null) return null;

    for (var attempt = 0; attempt < 5; attempt++) {
      final code = _generateCode();
      try {
        // Fails if the code already exists (rules: no update/delete), so a
        // collision surfaces as an error and we retry with a fresh code.
        await _codes.doc(code).set({
          'ownerUid': uid,
          'createdAt': FieldValue.serverTimestamp(),
        });
        await prefs.setString(_kMyCode, code);
        return code;
      } catch (_) {
        // collision or transient error — try again
      }
    }
    return null;
  }

  Future<String> shareLink() async {
    final code = await ensureMyCode() ?? '';
    String pkg = 'com.zetaidle.app';
    try {
      pkg = (await PackageInfo.fromPlatform()).packageName;
    } catch (_) {}
    final referrer = Uri.encodeComponent('ref=$code');
    return 'https://play.google.com/store/apps/details?id=$pkg&referrer=$referrer';
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Redemption (invitee side)
  // ──────────────────────────────────────────────────────────────────────────

  bool get hasRedeemed => _prefs?.getBool(_kRedeemed) ?? false;
  String? get redeemedCode => _prefs?.getString(_kRedeemedCode);

  Future<bool> _withinManualWindow() async {
    final prefs = await _p;
    final first = prefs.getInt(_kFirstLaunchMs);
    if (first == null) return true; // first launch right now
    final age = DateTime.now().millisecondsSinceEpoch - first;
    return age <= ReferralConfig.manualEntryWindow.inMilliseconds;
  }

  /// One-shot Play Install Referrer attribution on first Android launch.
  Future<void> applyInstallReferrerOnce() async {
    final prefs = await _p;
    if (prefs.getBool(_kInstallChecked) ?? false) return;
    await prefs.setBool(_kInstallChecked, true); // never re-run, even on failure
    if (hasRedeemed) return;
    final code = await _attribution.extractReferralCode();
    if (code == null) return;
    // Install-referrer codes are proven fresh, so they bypass the 24h window.
    await redeem(code, manual: false);
  }

  /// Validate + atomically claim a referral code. Credits are handled by the
  /// caller (GameState) after a successful commit.
  Future<ReferralRedeemResult> redeem(String raw, {required bool manual}) async {
    final code = ReferralConfig.normalize(raw);
    if (!ReferralConfig.isValidCode(code)) {
      return const ReferralRedeemResult(false, 'invalid', 'That code is not valid.');
    }
    if (hasRedeemed) {
      return const ReferralRedeemResult(
          false, 'already', 'You already used a referral code.');
    }
    if (manual && !await _withinManualWindow()) {
      return const ReferralRedeemResult(false, 'expired',
          'Referral codes can only be entered in your first 24 hours.');
    }

    final inviteeUid = await _ensureSignedIn();
    if (inviteeUid == null) {
      return const ReferralRedeemResult(
          false, 'auth', 'Could not verify your account. Try again later.');
    }

    try {
      // Resolve the inviter from the code.
      final codeSnap = await _codes.doc(code!).get();
      if (!codeSnap.exists) {
        return const ReferralRedeemResult(
            false, 'notfound', 'That code does not exist.');
      }
      final inviterUid = codeSnap.data()?['ownerUid'] as String?;
      if (inviterUid == null) {
        return const ReferralRedeemResult(false, 'notfound', 'That code does not exist.');
      }
      if (inviterUid == inviteeUid) {
        return const ReferralRedeemResult(
            false, 'self', "You can't use your own code.");
      }

      final hash = await deviceHash();
      final redemptionRef = _redemptions.doc(inviteeUid);
      final deviceRef = _devices.doc(hash);
      final inviteeRef = _codes.doc(code).collection('invitees').doc(inviteeUid);

      await _db.runTransaction((tx) async {
        final existingRedemption = await tx.get(redemptionRef);
        final existingDevice = await tx.get(deviceRef);
        if (existingRedemption.exists) {
          throw _ReferralAbort('already');
        }
        if (existingDevice.exists) {
          throw _ReferralAbort('device');
        }
        tx.set(redemptionRef, {
          'inviterUid': inviterUid,
          'inviterCode': code,
          'deviceHash': hash,
          'createdAt': FieldValue.serverTimestamp(),
        });
        tx.set(deviceRef, {
          'inviteeUid': inviteeUid,
          'createdAt': FieldValue.serverTimestamp(),
        });
        tx.set(inviteeRef, {
          'inviteeUid': inviteeUid,
          'inviterUid': inviterUid,
          'deviceHash': hash,
          'qualified': false,
          'createdAt': FieldValue.serverTimestamp(),
        });
      });

      final prefs = await _p;
      await prefs.setBool(_kRedeemed, true);
      await prefs.setString(_kRedeemedCode, code);
      return ReferralRedeemResult.success;
    } on _ReferralAbort catch (e) {
      if (e.reason == 'device') {
        return const ReferralRedeemResult(false, 'device',
            'This device has already redeemed a referral.');
      }
      return const ReferralRedeemResult(
          false, 'already', 'You already used a referral code.');
    } catch (_) {
      return const ReferralRedeemResult(
          false, 'error', 'Could not redeem right now. Try again later.');
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Qualification (invitee flips their own row on Tier 0 clear)
  // ──────────────────────────────────────────────────────────────────────────

  /// If this player redeemed a code and has cleared Tier 0, mark their invitee
  /// row `qualified: true`. Runs on Tier 0 victory AND on startup (offline
  /// clears). Idempotent via a local synced flag.
  Future<void> markQualifiedIfCleared(bool tier0Cleared) async {
    if (!tier0Cleared || !hasRedeemed) return;
    final prefs = await _p;
    if (prefs.getBool(_kQualifiedSynced) ?? false) return;
    final code = redeemedCode;
    final uid = _uid;
    if (code == null || uid == null) return;
    try {
      await _codes.doc(code).collection('invitees').doc(uid).set({
        'qualified': true,
        'qualifiedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      await prefs.setBool(_kQualifiedSynced, true);
    } catch (_) {
      // retry next sync
    }
  }

  // ──────────────────────────────────────────────────────────────────────────
  // Payouts (inviter reads qualified invitees, credits locally, capped at 5)
  // ──────────────────────────────────────────────────────────────────────────

  Future<Set<String>> _paidUids() async {
    final prefs = await _p;
    return (prefs.getStringList(_kPaidUids) ?? const []).toSet();
  }

  Future<int> paidCount() async => (await _paidUids()).length;

  Future<void> _markPaid(String inviteeUid) async {
    final prefs = await _p;
    final set = await _paidUids();
    set.add(inviteeUid);
    await prefs.setStringList(_kPaidUids, set.toList());
  }

  bool get hasClaimedWelcome => _prefs?.getBool(_kWelcomeClaimed) ?? false;
  Future<void> markWelcomeClaimed() async {
    final prefs = await _p;
    await prefs.setBool(_kWelcomeClaimed, true);
  }

  /// A read-only snapshot for the UI: how many invitees have qualified and how
  /// many reward slots remain.
  Future<ReferralStatus> fetchStatus() async {
    final code = await ensureMyCode();
    final paid = await _paidUids();
    if (code == null) {
      return ReferralStatus(
          code: null, qualifiedCount: 0, rewardedCount: paid.length);
    }
    var qualified = 0;
    try {
      final snap = await _codes
          .doc(code)
          .collection('invitees')
          .where('qualified', isEqualTo: true)
          .get();
      qualified = snap.size;
    } catch (_) {}
    return ReferralStatus(
      code: code,
      qualifiedCount: qualified,
      rewardedCount: paid.length,
    );
  }

  /// Find newly-qualified invitees not yet paid (respecting the 5-cap) and hand
  /// each to [credit]. Returns the number credited. [credit] performs the actual
  /// local wallet mutation (and its own per-save idempotency).
  Future<int> syncInviterRewards(void Function(String inviteeUid) credit) async {
    final code = myCode ?? await ensureMyCode();
    if (code == null) return 0;
    final paid = await _paidUids();
    if (paid.length >= ReferralConfig.maxRewardedReferrals) return 0;

    QuerySnapshot<Map<String, dynamic>> snap;
    try {
      snap = await _codes
          .doc(code)
          .collection('invitees')
          .where('qualified', isEqualTo: true)
          .get();
    } catch (_) {
      return 0;
    }

    var credited = 0;
    for (final doc in snap.docs) {
      if (paid.length >= ReferralConfig.maxRewardedReferrals) break;
      final inviteeUid = doc.id;
      if (paid.contains(inviteeUid)) continue;
      credit(inviteeUid);
      await _markPaid(inviteeUid);
      paid.add(inviteeUid);
      credited++;
    }
    return credited;
  }
}

/// Snapshot for the referral UI.
class ReferralStatus {
  const ReferralStatus({
    required this.code,
    required this.qualifiedCount,
    required this.rewardedCount,
  });
  final String? code;
  final int qualifiedCount; // invitees who cleared Tier 0
  final int rewardedCount;  // invitees already paid out (<= 5)
  int get remainingSlots =>
      (ReferralConfig.maxRewardedReferrals - rewardedCount).clamp(0, 5);
}

class _ReferralAbort implements Exception {
  _ReferralAbort(this.reason);
  final String reason;
}
