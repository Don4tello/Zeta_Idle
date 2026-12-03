import 'dart:async' show Completer;
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb, kDebugMode;
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'analytics_service.dart';
import 'telemetry_service.dart';
import 'web_ad_service.dart';

class AdService {
  AdService._();
  static final AdService instance = AdService._();

  RewardedAd? _rewardedAd;
  bool _isLoaded = false;
  bool _isLoading = false;

  // ── Ad Unit IDs ────────────────────────────────────────────────────────────
  // Google's test IDs — always fill during development / internal testing.
  // Replace _realRewardedId* with your actual AdMob rewarded ad unit IDs
  // (create them in AdMob console → your app → Ad units → Rewarded).
  static const _testRewardedIdAndroid = 'ca-app-pub-3940256099942544/5224354917';
  static const _testRewardedIdIOS     = 'ca-app-pub-3940256099942544/1712485313';
  // "Zeta Idle Zcoin Rewards" rewarded unit (AdMob console, Android app
  // ca-app-pub-4594124599183133~3343184832 — must match AndroidManifest).
  static const _realRewardedIdAndroid = 'ca-app-pub-4594124599183133/3409384009';
  static const _realRewardedIdIOS     = 'ca-app-pub-4594124599183133/REPLACE_ME';

  String get _adUnitId {
    final real = Platform.isAndroid ? _realRewardedIdAndroid : _realRewardedIdIOS;
    // Fall back to test IDs when real IDs haven't been configured yet
    if (kDebugMode || real.contains('REPLACE_ME')) {
      return Platform.isAndroid ? _testRewardedIdAndroid : _testRewardedIdIOS;
    }
    return real;
  }

  bool get isSupported => !kIsWeb && (Platform.isAndroid || Platform.isIOS);
  bool get isLoaded => _isLoaded;

  static Future<void> initialize() async {
    if (kIsWeb) return;
    if (!Platform.isAndroid && !Platform.isIOS) return;
    // Gather UMP (GDPR/EEA) consent BEFORE initialising ads. Required by
    // AdMob policy; without it EEA/UK users get no consent prompt and ads may
    // be withheld. Best-effort — any failure falls through to ad init so
    // non-EEA users are never blocked from ads.
    await _gatherConsent();
    await MobileAds.instance.initialize();
    instance.loadRewardedAd();
  }

  /// Request the latest consent info and show the consent form if the user's
  /// region (EEA/UK) requires it. Safe to call on every launch — the SDK only
  /// shows the form when needed.
  static Future<void> _gatherConsent() async {
    try {
      final params = ConsentRequestParameters();
      final completer = Completer<void>();
      ConsentInformation.instance.requestConsentInfoUpdate(
        params,
        () async {
          try {
            await ConsentForm.loadAndShowConsentFormIfRequired((_) {});
          } catch (_) {}
          if (!completer.isCompleted) completer.complete();
        },
        (_) { if (!completer.isCompleted) completer.complete(); },
      );
      await completer.future;
    } catch (_) {
      // Never block ad init on a consent failure.
    }
  }

  void loadRewardedAd() {
    if (!isSupported) return;
    // Don't fire a fresh load() if we already have an ad cached or a load is
    // in flight — redundant requests burn fill and drag down Show Rate, which
    // lowers AdMob's auction value for our inventory over time.
    if (_isLoaded || _isLoading) return;
    _isLoading = true;
    RewardedAd.load(
      adUnitId: _adUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _isLoaded = true;
          _isLoading = false;
        },
        onAdFailedToLoad: (error) {
          _rewardedAd = null;
          _isLoaded = false;
          _isLoading = false;
          // Retry after a short delay
          Future.delayed(const Duration(seconds: 30), loadRewardedAd);
        },
      ),
    );
  }

  /// Fan ad-funnel events out to Firebase Analytics (prod source of truth) and
  /// the Firestore telemetry mirror (test-build pull convenience) in one place.
  void _trackAd(String placement, String result, [String? reason]) {
    switch (result) {
      case 'requested':
        AnalyticsService.instance.adRequested(placement);
      case 'watched':
        AnalyticsService.instance.adWatched(placement);
      case 'failed':
        AnalyticsService.instance.adFailed(placement, reason ?? 'unknown');
    }
    TelemetryService.recordAd(placement: placement, result: result, reason: reason);
  }

  /// [placement] is a stable id for WHERE the ad was offered (e.g.
  /// 'daily_chest_2x', 'speed_boost_2x') — it keys all the ad-funnel analytics.
  Future<void> showRewardedAd({
    required String placement,
    required void Function() onRewarded,
    required void Function() onFailed,
  }) async {
    if (!isSupported) {
      if (kIsWeb) {
        // Web: real rewarded ad via H5 Games Ads. Reward is granted ONLY when an
        // ad is actually viewed — never a free grant (this closes the earlier
        // "watch ad → free ZCoins" behaviour the desktop stub caused on web).
        _trackAd(placement, 'requested');
        await WebAdService.showRewarded(
          placement: placement,
          onRewarded: () {
            _trackAd(placement, 'watched');
            onRewarded();
          },
          onFailed: () {
            _trackAd(placement, 'failed', 'web_no_fill');
            onFailed();
          },
        );
        return;
      }
      // Windows/desktop dev: simulate a 3-second ad for testing. Not tracked —
      // these aren't real impressions and would skew the funnel.
      await Future.delayed(const Duration(seconds: 3));
      onRewarded();
      return;
    }

    _trackAd(placement, 'requested');

    if (_rewardedAd == null) {
      _trackAd(placement, 'failed', 'no_fill');
      onFailed();
      loadRewardedAd(); // try to load for next time
      return;
    }

    bool rewarded = false;
    _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _rewardedAd = null;
        _isLoaded = false;
        loadRewardedAd();
        // Check reward only after the ad closes — onUserEarnedReward fires
        // just before dismiss, so rewarded is already true by this point.
        if (rewarded) {
          _trackAd(placement, 'watched');
          onRewarded();
        }
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _rewardedAd = null;
        _isLoaded = false;
        _trackAd(placement, 'failed', 'show_error');
        onFailed();
        loadRewardedAd();
      },
    );

    _rewardedAd!.show(
      onUserEarnedReward: (_, __) => rewarded = true,
    );
  }
}
