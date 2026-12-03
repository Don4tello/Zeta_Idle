/// No-op stub used on native (Android/iOS/desktop) builds, where rewarded ads
/// are served by AdMob via AdService, not H5 Games Ads. Never actually invoked
/// on native because AdService only delegates here on web.
class WebAdService {
  const WebAdService._();

  /// Mirrors the web impl's signature. On native this is a no-op that reports
  /// failure (so no reward is granted if it is ever reached).
  static Future<void> showRewarded({
    required String placement,
    required void Function() onRewarded,
    required void Function() onFailed,
  }) async {
    onFailed();
  }
}
