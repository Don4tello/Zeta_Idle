import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'analytics_service.dart';

/// Holds the user's chosen app locale. `null` = follow the device/system locale.
/// Persisted locally and listened to by the root MaterialApp, so switching
/// language in Settings applies instantly without a restart.
///
/// Adding a language is purely data: drop in lib/l10n/app_<code>.arb, run
/// `flutter gen-l10n`, and add the code to [supported] below.
class LocaleController extends ValueNotifier<Locale?> {
  LocaleController._() : super(null);
  static final LocaleController instance = LocaleController._();

  static const _key = 'zeta_idle_locale';

  /// Languages offered in the in-app picker (beyond "System default"). Keep in
  /// sync with the shipped app_<code>.arb files.
  static const List<Locale> supported = <Locale>[
    Locale('en'),
    Locale('de'),
    Locale('es'),
    Locale('fr'),
    Locale('pl'),
    Locale('pt'),
    Locale('ko'),
    Locale('ja'),
    Locale('it'),
  ];

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_key);
    if (code != null && code.isNotEmpty) value = Locale(code);
    reportLanguage();
  }

  Future<void> setLocale(Locale? locale) async {
    value = locale;
    final prefs = await SharedPreferences.getInstance();
    if (locale == null) {
      await prefs.remove(_key);
    } else {
      await prefs.setString(_key, locale.languageCode);
    }
    reportLanguage();
  }

  static final Set<String> _supportedCodes =
      supported.map((l) => l.languageCode).toSet();

  /// Report the EFFECTIVE language the app renders in to analytics, so metrics
  /// can be split by actual in-app language (translations vs the English
  /// fallback). Explicit pick → that code; otherwise the device language if it's
  /// supported, else English. Never allowed to throw.
  void reportLanguage() {
    try {
      final explicit = value;
      if (explicit != null) {
        AnalyticsService.instance.setAppLanguage(explicit.languageCode, 'explicit');
        return;
      }
      final device = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
      if (_supportedCodes.contains(device)) {
        AnalyticsService.instance.setAppLanguage(device, 'system');
      } else {
        AnalyticsService.instance.setAppLanguage('en', 'fallback');
      }
    } catch (_) {/* analytics must never affect startup */}
  }
}
