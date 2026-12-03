import 'dart:convert';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'remote_config_service.dart';

/// Writes fight balance telemetry (the same JSON that `DebugLogger.balance`
/// emits) to a Firestore `telemetry` collection, so runs can be queried in the
/// Firebase console WITHOUT adb / logcat / a plugged-in device.
///
/// Two independent ways to turn it on, BOTH default OFF so a normal production
/// build never writes:
///   1. Compile flag — `flutter build ... --dart-define=ZETA_TELEMETRY=1`
///      (forces it on for local dev builds).
///   2. Remote Config — set `telemetry_enabled = true` in the Firebase console.
///      One build (e.g. the closed-test .aab) can be flipped on live for testers
///      and back off before/for production, with `telemetry_sample_pct` to dial
///      down volume. Toggles land within Remote Config's fetch window (~1h).
///
/// Then read/filter the `telemetry` collection in the Firebase console.
class TelemetryService {
  TelemetryService._();

  /// Dev compile flag — forces telemetry on regardless of Remote Config.
  static const bool _forceOn =
      bool.fromEnvironment('ZETA_TELEMETRY', defaultValue: false);

  static final Random _rng = Random();

  /// Groups every fight from one app run together (set once at startup).
  static String? sessionId;

  /// Stable per-install player id — the anonymous Firebase Auth uid (signed in
  /// at launch, preserved across sessions, and linked through on Google
  /// sign-in). This is what turns per-fight telemetry into per-PLAYER data, so
  /// real progression and return can be measured from the `telemetry` pull.
  /// Read defensively — never allowed to throw into gameplay.
  static String? get _uid {
    try { return FirebaseAuth.instance.currentUser?.uid; } catch (_) { return null; }
  }

  /// Record one fight — the compact JSON line `DebugLogger.balance` emits.
  /// No-op unless enabled by the compile flag or Remote Config (both OFF by
  /// default). Fire-and-forget; never allowed to affect gameplay.
  static void recordFight(String jsonLine) {
    final on = _forceOn || RemoteConfigService.instance.telemetryEnabled;
    if (!on) return;
    // Sampling (Remote-Config path only) so a wider rollout can't write-storm.
    if (!_forceOn) {
      final pct = RemoteConfigService.instance.telemetrySamplePct;
      if (pct < 100 && _rng.nextDouble() * 100 >= pct) return;
    }
    try {
      final uid = _uid;
      final data = <String, dynamic>{
        ...(jsonDecode(jsonLine) as Map<String, dynamic>),
        'ts': FieldValue.serverTimestamp(),
        if (sessionId != null) 'session': sessionId,
        if (uid != null) 'uid': uid,
      };
      FirebaseFirestore.instance
          .collection('telemetry')
          .add(data)
          .then((_) {}, onError: (_) {});
    } catch (_) {/* telemetry must never affect gameplay */}
  }

  /// Record one rewarded-ad funnel event, mirrored into the SAME `telemetry`
  /// collection as fights (tagged `kind: 'ad'`) so `pull_telemetry.ps1` picks
  /// ad usage up alongside combat with no extra tooling. Gated by the same
  /// flags as [recordFight] — OFF in production, so this is a test-build
  /// convenience; the always-on source for prod ad stats is Firebase Analytics
  /// (ad_requested / ad_watched / ad_failed) and the AdMob console.
  ///
  /// [result] is 'requested' | 'watched' | 'failed'; [reason] annotates failures
  /// ('no_fill' | 'show_error'). Not sampled — ad events are low-volume and we
  /// want every one.
  static void recordAd({
    required String placement,
    required String result,
    String? reason,
  }) {
    final on = _forceOn || RemoteConfigService.instance.telemetryEnabled;
    if (!on) return;
    try {
      final uid = _uid;
      final data = <String, dynamic>{
        'kind': 'ad',
        'placement': placement,
        'result': result,
        if (reason != null) 'reason': reason,
        'ts': FieldValue.serverTimestamp(),
        if (sessionId != null) 'session': sessionId,
        if (uid != null) 'uid': uid,
      };
      FirebaseFirestore.instance
          .collection('telemetry')
          .add(data)
          .then((_) {}, onError: (_) {});
    } catch (_) {/* telemetry must never affect gameplay */}
  }
}
