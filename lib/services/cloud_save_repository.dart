import 'dart:convert' show jsonEncode;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, immutable;

/// Current save schema version written to the cloud document. Bump when the
/// serialized save shape changes in a way the server/other clients must know.
const int kCloudSchemaVersion = 1;

/// What to do when a local save and a cloud save both exist and differ.
enum SaveConflictResolution {
  /// No conflict — safe to proceed without prompting.
  none,

  /// Cloud is strictly newer (higher revision / newer timestamp). Prefer cloud.
  useCloud,

  /// Local is strictly newer. Prefer local (push up).
  useLocal,

  /// Genuinely ambiguous (diverged) — must ask the player.
  prompt,
}

/// Immutable snapshot of the cloud save document at
/// `users/{uid}/save_data/main`.
@immutable
class CloudSave {
  const CloudSave({
    required this.saveJson,
    required this.saveRevision,
    required this.updatedAt,
    required this.platform,
    required this.schemaVersion,
    required this.progressionSummary,
    required this.pendingZCoins,
    required this.zcoinsBalance,
    required this.unlockedBundles,
    required this.verifiedPurchases,
  });

  final String saveJson; // jsonEncode(GameState.toJson())
  final int saveRevision; // monotonic, incremented on every push
  final DateTime? updatedAt; // server timestamp
  final String platform; // 'web' | 'android' | ...
  final int schemaVersion;
  final Map<String, dynamic> progressionSummary; // {level, tier, stage, zcoins}
  final int pendingZCoins; // credited by the Stripe webhook, claimed by client
  final int zcoinsBalance; // optional server-authoritative mirror
  final List<String> unlockedBundles; // entitlement flags from purchases
  final List<String> verifiedPurchases; // stripe session ids / order ids

  factory CloudSave.fromMap(Map<String, dynamic> m) => CloudSave(
        saveJson: (m['saveJson'] as String?) ?? '',
        saveRevision: (m['saveRevision'] as num?)?.toInt() ?? 0,
        updatedAt: (m['updatedAt'] as Timestamp?)?.toDate(),
        platform: (m['platform'] as String?) ?? 'unknown',
        schemaVersion: (m['schemaVersion'] as num?)?.toInt() ?? 1,
        progressionSummary:
            (m['progressionSummary'] as Map?)?.cast<String, dynamic>() ?? {},
        pendingZCoins: (m['pendingZCoins'] as num?)?.toInt() ?? 0,
        zcoinsBalance: (m['zcoinsBalance'] as num?)?.toInt() ?? 0,
        unlockedBundles:
            ((m['unlockedBundles'] as List?) ?? const []).cast<String>(),
        verifiedPurchases:
            ((m['verifiedPurchases'] as List?) ?? const []).cast<String>(),
      );

  bool get isEmpty => saveJson.isEmpty;
}

/// The local side of a conflict comparison.
@immutable
class LocalSaveMeta {
  const LocalSaveMeta({required this.saveRevision, required this.updatedAtMs});
  final int saveRevision;
  final int updatedAtMs; // local wall-clock ms of last local save
}

/// Cross-play cloud save engine. Single source of truth lives at
/// `users/{uid}/save_data/main`; local storage is the instant offline cache.
///
/// Firestore-touching methods are best-effort and guarded; the pure helpers
/// ([resolveConflict], [mergePending]) carry the logic and are unit-tested
/// without any Firebase dependency.
class CloudSaveRepository {
  CloudSaveRepository({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  static String platformTag() =>
      kIsWeb ? 'web' : defaultTargetPlatform.name; // android/iOS/windows/...

  DocumentReference<Map<String, dynamic>> _mainDoc(String uid) =>
      _db.collection('users').doc(uid).collection('save_data').doc('main');

  // ── Pure logic (unit-tested) ───────────────────────────────────────────────

  /// Decide what to do given local vs cloud metadata. Revision is the primary
  /// signal (monotonic); timestamps break ties. "Diverged" (both advanced past
  /// the last common point) surfaces as [SaveConflictResolution.prompt].
  static SaveConflictResolution resolveConflict({
    required LocalSaveMeta? local,
    required CloudSave? cloud,
  }) {
    final hasCloud = cloud != null && !cloud.isEmpty;
    final hasLocal = local != null && local.saveRevision >= 0;
    if (!hasCloud) return SaveConflictResolution.useLocal; // nothing in cloud
    if (!hasLocal) return SaveConflictResolution.useCloud; // fresh install

    final lr = local.saveRevision;
    final cr = cloud.saveRevision;
    if (cr == lr) return SaveConflictResolution.none; // same point
    // If local descends from cloud (local revision strictly ahead) prefer local;
    // if cloud is strictly ahead prefer cloud. Both can't be "ahead" of a shared
    // revision, so a mismatch where neither clearly derives from the other (e.g.
    // local edited offline while cloud also advanced) is ambiguous → prompt.
    final cloudMs = cloud.updatedAt?.millisecondsSinceEpoch ?? 0;
    final localMs = local.updatedAtMs;
    if (cr > lr && cloudMs >= localMs) return SaveConflictResolution.useCloud;
    if (lr > cr && localMs >= cloudMs) return SaveConflictResolution.useLocal;
    return SaveConflictResolution.prompt; // revisions and clocks disagree
  }

  /// Fold [pendingZCoins] into a wallet. Returns the new wallet total and the
  /// new pending value (always 0). Idempotent: applying the result again adds
  /// nothing, because pending is cleared to 0.
  static ({int wallet, int pending}) mergePending({
    required int wallet,
    required int pendingZCoins,
  }) {
    if (pendingZCoins <= 0) return (wallet: wallet, pending: 0);
    return (wallet: wallet + pendingZCoins, pending: 0);
  }

  // ── Firestore I/O ───────────────────────────────────────────────────────────

  /// Read the cloud save, auto-migrating a legacy `zeta_idle_saves/{uid}` doc
  /// forward on first read if the new path is empty.
  Future<CloudSave?> pullCloudSave(String uid) async {
    try {
      final snap = await _mainDoc(uid).get();
      if (snap.exists && (snap.data()?['saveJson'] as String?) != null) {
        return CloudSave.fromMap(snap.data()!);
      }
      // New path empty → attempt one-time migration from the legacy store.
      final migrated = await _migrateLegacy(uid);
      return migrated;
    } catch (_) {
      return null;
    }
  }

  /// Copy a legacy `zeta_idle_saves/{uid}` save into the new path exactly once.
  /// Legacy stored per-slot maps under `slot_<n>`; we migrate slot_0 (the
  /// primary) since the new model is single-save-per-account.
  Future<CloudSave?> _migrateLegacy(String uid) async {
    try {
      final legacy =
          await _db.collection('zeta_idle_saves').doc(uid).get();
      if (!legacy.exists) return null;
      final data = legacy.data();
      final slot0 = data?['slot_0'];
      if (slot0 is! Map) return null;
      final saveJson = _encode(Map<String, dynamic>.from(slot0));
      final ts = data?['ts_0'];
      await _mainDoc(uid).set({
        'saveJson': saveJson,
        'saveRevision': 1,
        'updatedAt': FieldValue.serverTimestamp(),
        'platform': platformTag(),
        'schemaVersion': kCloudSchemaVersion,
        'progressionSummary': _summaryFromSave(Map<String, dynamic>.from(slot0)),
        'pendingZCoins': 0,
        'zcoinsBalance': 0,
        'unlockedBundles': <String>[],
        'verifiedPurchases': <String>[],
        'migratedFromLegacyAt': FieldValue.serverTimestamp(),
        if (ts is Timestamp) 'legacyTs': ts,
      }, SetOptions(merge: true));
      final snap = await _mainDoc(uid).get();
      return snap.exists ? CloudSave.fromMap(snap.data()!) : null;
    } catch (_) {
      return null;
    }
  }

  /// Push the local save up, incrementing [saveRevision] and stamping the
  /// server time. Uses a transaction with a revision guard so a stale tab /
  /// offline device cannot silently clobber newer progress: if the stored
  /// revision is already >= [expectedRevision], the push is rejected (returns
  /// the current cloud state for the caller to reconcile) unless [force] is set.
  ///
  /// Pending/entitlement fields are left untouched here (only the webhook/admin
  /// writes them), except that the client is allowed to clear pendingZCoins to
  /// 0 after claiming — pass [clearPending] for that.
  Future<CloudSavePushResult> pushCloudSave(
    String uid, {
    required String saveJson,
    required int expectedRevision,
    required Map<String, dynamic> progressionSummary,
    bool force = false,
    bool clearPending = false,
  }) async {
    final ref = _mainDoc(uid);
    try {
      final result = await _db.runTransaction<CloudSavePushResult>((tx) async {
        final snap = await tx.get(ref);
        final current =
            snap.exists ? CloudSave.fromMap(snap.data()!) : null;
        final currentRev = current?.saveRevision ?? 0;
        if (!force && current != null && currentRev > expectedRevision) {
          // Someone else advanced the cloud — don't overwrite silently.
          return CloudSavePushResult.stale(current);
        }
        final newRev = currentRev + 1;
        tx.set(ref, {
          'saveJson': saveJson,
          'saveRevision': newRev,
          'updatedAt': FieldValue.serverTimestamp(),
          'platform': platformTag(),
          'schemaVersion': kCloudSchemaVersion,
          'progressionSummary': progressionSummary,
          if (clearPending) 'pendingZCoins': 0,
        }, SetOptions(merge: true));
        return CloudSavePushResult.ok(newRev);
      });
      return result;
    } catch (_) {
      return const CloudSavePushResult._(ok: false, stale: false, revision: 0);
    }
  }

  /// Atomically claim any server-credited [pendingZCoins]: reads the current
  /// pending value, returns it to the caller to add to the wallet, and zeroes
  /// it. Idempotent — if pending is already 0, returns 0 and writes nothing.
  Future<int> claimPendingZCoins(String uid) async {
    final ref = _mainDoc(uid);
    try {
      return await _db.runTransaction<int>((tx) async {
        final snap = await tx.get(ref);
        if (!snap.exists) return 0;
        final pending =
            (snap.data()?['pendingZCoins'] as num?)?.toInt() ?? 0;
        if (pending <= 0) return 0;
        tx.update(ref, {'pendingZCoins': 0});
        return pending;
      });
    } catch (_) {
      return 0;
    }
  }

  /// Live updates to the cloud save (for open tabs — reflects webhook credits
  /// and sign-ins on other devices in real time).
  Stream<CloudSave?> watchCloudSave(String uid) {
    try {
      return _mainDoc(uid).snapshots().map(
            (s) => s.exists && (s.data()?['saveJson'] != null)
                ? CloudSave.fromMap(s.data()!)
                : null,
          );
    } catch (_) {
      return const Stream<CloudSave?>.empty();
    }
  }

  // ── helpers ──────────────────────────────────────────────────────────────
  static String _encode(Map<String, dynamic> m) => jsonEncode(m);

  static Map<String, dynamic> _summaryFromSave(Map<String, dynamic> save) {
    final hero = (save['hero'] as Map?)?.cast<String, dynamic>();
    return {
      'level': hero?['level'] ?? 0,
      'highestUnlockedTier': save['highestUnlockedTier'] ?? 0,
      'campaignStageIndex': save['campaignStageIndex'] ?? 0,
      'zcoins': save['zcoins'] ?? 0,
    };
  }
}

/// Result of [CloudSaveRepository.pushCloudSave].
@immutable
class CloudSavePushResult {
  const CloudSavePushResult._(
      {required this.ok, required this.stale, required this.revision, this.cloud});
  factory CloudSavePushResult.ok(int revision) =>
      CloudSavePushResult._(ok: true, stale: false, revision: revision);
  factory CloudSavePushResult.stale(CloudSave cloud) => CloudSavePushResult._(
      ok: false, stale: true, revision: cloud.saveRevision, cloud: cloud);

  final bool ok;
  final bool stale; // cloud was newer; caller should reconcile/prompt
  final int revision; // the revision now stored (on ok) or the cloud's (on stale)
  final CloudSave? cloud; // present when stale
}
