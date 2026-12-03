import 'dart:async';
import 'dart:js_interop';

// Web rewarded ads via Google H5 Games Ads (the AdSense "Ad Placement API").
// The `adBreak` / `adConfig` globals are installed by the snippet in
// web/index.html (loaded from adsbygoogle.js). We only grant the reward when
// the ad is actually VIEWED — never on dismiss / no-fill / error.
// Docs: developers.google.com/ad-placement-api

/// The options object passed to `adBreak(...)`.
extension type _AdBreakOptions._(JSObject _) implements JSObject {
  external factory _AdBreakOptions({
    String type, // 'reward' | 'preroll' | 'next' | 'pause' | 'browse'
    String name, // placement id (analytics)
    JSFunction beforeReward, // (showAdFn) => call showAdFn() to display the ad
    JSFunction adViewed, // reward earned
    JSFunction adDismissed, // closed before earning
    JSFunction adBreakDone, // always fires last, with a placementInfo
  });
}

/// The placementInfo passed to adBreakDone. `breakStatus` is one of
/// 'viewed' | 'dismissed' | 'notReady' | 'timeout' | 'error' |
/// 'frequencyCapped' | 'ignored' | 'other'.
extension type _PlacementInfo(JSObject _) implements JSObject {
  external String get breakStatus;
}

@JS('adBreak')
external void _adBreak(_AdBreakOptions options);

@JS('adBreak')
external JSAny? get _adBreakGlobal; // null when the snippet isn't present

class WebAdService {
  const WebAdService._();

  /// Show an H5 rewarded ad for [placement]. Calls [onRewarded] ONLY if the ad
  /// is viewed to completion; otherwise [onFailed]. Never throws.
  static Future<void> showRewarded({
    required String placement,
    required void Function() onRewarded,
    required void Function() onFailed,
  }) async {
    // If the Ad Placement API isn't on the page (snippet missing / blocked),
    // fail closed — no reward.
    if (_adBreakGlobal == null) {
      onFailed();
      return;
    }

    var rewarded = false;
    var settled = false;
    Timer? timeout;
    void settle(bool ok) {
      if (settled) return;
      settled = true;
      timeout?.cancel();
      (ok ? onRewarded : onFailed)();
    }

    // Fail closed if the SDK never calls back (e.g. unapproved client id,
    // blocked script) so the reward flow neither hangs nor grants for free.
    timeout = Timer(const Duration(seconds: 12), () => settle(false));

    try {
      _adBreak(_AdBreakOptions(
        type: 'reward',
        name: placement,
        // The SDK calls this only when an ad is ready; invoke showAdFn to play.
        beforeReward: ((JSFunction showAdFn) {
          showAdFn.callAsFunction();
        }).toJS,
        adViewed: (() {
          rewarded = true;
        }).toJS,
        adDismissed: (() {
          // closed early → no reward (settled by adBreakDone)
        }).toJS,
        adBreakDone: ((JSObject info) {
          final status = _PlacementInfo(info).breakStatus;
          settle(rewarded || status == 'viewed');
        }).toJS,
      ));
    } catch (_) {
      settle(false);
    }
  }
}
