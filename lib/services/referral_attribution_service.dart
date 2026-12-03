import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:play_install_referrer/play_install_referrer.dart';

import 'referral_config.dart';

/// Reads the Google Play **Install Referrer** exactly once on the first Android
/// launch and extracts a `ref=<CODE>` referral code from it.
///
/// Share links are built as:
///   `https://play.google.com/store/apps/details?id=<pkg>&referrer=ref%3D<CODE>`
/// so after a Play Store install the referrer string looks like
/// `ref=ZETA-ABC234` (possibly alongside other `utm_*` params). We parse that
/// query string and return the code if — and only if — it is a well-formed
/// `ZETA-XXXXXX` code.
///
/// This only ever runs on Android (the Play Install Referrer API has no
/// iOS/web/desktop implementation); every other platform returns `null`.
class ReferralAttributionService {
  const ReferralAttributionService();

  bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Fetches the install referrer and returns a valid `ZETA-XXXXXX` code, or
  /// `null` if unavailable / malformed / not Android. Never throws — a missing
  /// Play Store context (sideload, emulator) just yields `null`.
  Future<String?> extractReferralCode() async {
    if (!_isAndroid) return null;
    try {
      final details = await PlayInstallReferrer.installReferrer;
      final raw = details.installReferrer;
      if (raw == null || raw.isEmpty) return null;
      return _parseCode(raw);
    } catch (_) {
      // Play Store not present, API unavailable, or already consumed — ignore.
      return null;
    }
  }

  /// Pull a referral code out of a raw install-referrer query string such as
  /// `ref=ZETA-ABC234&utm_source=share`. Tolerant of URL-encoding and of the
  /// code arriving without the `ref=` wrapper.
  String? _parseCode(String raw) {
    // The referrer is a query string; parse it as one.
    final params = Uri.splitQueryString(raw);
    final candidates = <String?>[
      params['ref'],
      params['referrer'],
      raw, // fall back to the whole string in case it's just the bare code
    ];
    for (final c in candidates) {
      final code = ReferralConfig.normalize(c);
      if (code != null && ReferralConfig.isValidCode(code)) return code;
    }
    return null;
  }
}
