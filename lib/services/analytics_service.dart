import 'package:firebase_analytics/firebase_analytics.dart';

import '../demo_config.dart' show kIsDevBuild;

/// Thin wrapper over Firebase Analytics for game-specific events.
///
/// Safe no-op until [init] is called with a real instance (e.g. it stays a
/// no-op on Windows/web where Firebase is skipped, or if analytics init fails),
/// and every log is fire-and-forget so it can never affect gameplay.
///
/// Event/param names follow GA4 rules: names start with a letter, <=40 chars;
/// string values <=100 chars; <=25 params per event. Reserved names (purchase,
/// screen_view, session_start, first_open, …) are avoided.
class AnalyticsService {
  AnalyticsService._();
  static final AnalyticsService instance = AnalyticsService._();

  FirebaseAnalytics? _fa;
  void init(FirebaseAnalytics fa) => _fa = fa;

  void _log(String name, [Map<String, Object?>? params]) {
    final fa = _fa;
    if (fa == null) return;
    Map<String, Object>? clean;
    if (params != null && params.isNotEmpty) {
      clean = {};
      params.forEach((k, v) {
        if (v == null) return;
        // GA4 only accepts String/num values.
        if (v is bool) {
          clean![k] = v ? 1 : 0;
        } else if (v is String) {
          clean![k] = v.length > 100 ? v.substring(0, 100) : v;
        } else if (v is num) {
          clean![k] = v;
        } else {
          clean![k] = v.toString();
        }
      });
    }
    // Fire-and-forget; never let analytics throw into gameplay.
    fa.logEvent(name: name, parameters: clean).catchError((_) {});
  }

  // ── Onboarding (retention funnel: first_open → character_created → stage_reached) ─
  void characterCreated(String heroClass, String race, {bool quickStart = false}) =>
      _log('character_created',
          {'hero_class': heroClass, 'race': race, 'quick_start': quickStart});

  // ── Progression ─────────────────────────────────────────────────────────────
  void levelUp(int level, String heroClass) =>
      _log('level_up', {'level': level, 'hero_class': heroClass});

  void stageReached(int stage) => _log('stage_reached', {'stage': stage});

  void bossDefeated(int stage) => _log('boss_defeated', {'stage': stage});

  void featureUnlocked(String feature, int stage) =>
      _log('feature_unlocked', {'feature': feature, 'stage': stage});

  void prestige(int newLevel, int soulsEarned, int stageReached) => _log(
      'prestige',
      {'level': newLevel, 'souls': soulsEarned, 'stage': stageReached});

  void ascend(int ascensionLevel) =>
      _log('ascend', {'level': ascensionLevel});

  void subclassChosen(String subclassId, String heroClass) =>
      _log('subclass_chosen', {'subclass': subclassId, 'hero_class': heroClass});

  // ── Economy ─────────────────────────────────────────────────────────────────
  /// A spend at a sink, so sources vs sinks can be compared per currency.
  /// NB: the parameter is `currency_type`, not `currency` — GA4 reserves
  /// `currency` (ISO-4217) so it can't be a custom dimension.
  void currencySpent(String currency, int amount, String sink) => _log(
      'currency_spent', {'currency_type': currency, 'amount': amount, 'sink': sink});

  /// Currency gained from a source (kill/boss/idle/…), the faucet side of the
  /// economy — pair with [currencySpent] to balance sources vs sinks.
  /// NB: `earn_source` not `source` — GA4 reserves `source` (traffic).
  void currencyEarned(String currency, int amount, String source) => _log(
      'currency_earned', {'currency_type': currency, 'amount': amount, 'earn_source': source});

  /// A lost battle — the #1 difficulty signal. Pair with [stageReached] /
  /// [bossDefeated] to compute per-stage clear rates and spot walls.
  void battleDefeat({
    required int stage,
    required String enemyId,
    required bool isBoss,
    required int heroLevel,
  }) =>
      _log('battle_defeat', {
        'stage': stage,
        'enemy': enemyId,
        'is_boss': isBoss,
        'hero_level': heroLevel,
      });

  /// Periodic snapshot of balances + progression, for balance/pacing curves.
  void economySnapshot({
    required int stage,
    required int level,
    required int prestige,
    required int gold,
    required int shards,
    required int echoes,
    required int zcoins,
    required int mythril,
  }) =>
      _log('economy_snapshot', {
        'stage': stage,
        'level': level,
        'prestige': prestige,
        'gold': gold,
        'shards': shards,
        'echoes': echoes,
        'zcoins': zcoins,
        'mythril': mythril,
      });

  // ── Monetization / cosmetics ────────────────────────────────────────────────
  void iapPurchase(String productId) =>
      _log('iap_purchase', {'product': productId, 'env': kIsDevBuild ? 'dev' : 'real'});

  /// GA4's reserved `purchase` event — feeds Firebase revenue reports.
  /// [value] is the localized price (rawPrice), [currency] an ISO-4217 code.
  ///
  /// Skipped entirely on DEV builds: license-tester "purchases" are free test
  /// transactions that still report the real store price, so logging them would
  /// inflate revenue reports with money nobody actually spent.
  void purchase({
    required double value,
    required String currency,
    String? productId,
  }) {
    if (kIsDevBuild) return;
    final fa = _fa;
    if (fa == null || value <= 0 || currency.isEmpty) return;
    fa.logPurchase(
      value: value,
      currency: currency,
      parameters: productId == null ? null : {'product': productId},
    ).catchError((_) {});
  }

  void cosmeticUnlocked(String type, String id) =>
      _log('cosmetic_unlocked', {'type': type, 'id': id});

  // Rewarded-ad funnel, logged per placement so we can see which reward drives
  // ad engagement and the show/fill success rate. All routed through
  // AdService.showRewardedAd (one call site per outcome) so coverage can't drift.
  //   ad_requested → a rewarded ad was asked for (user tapped the reward)
  //   ad_watched   → the ad played and the reward was granted
  //   ad_failed    → no fill / show error (reason param distinguishes them)
  void adRequested(String placement) =>
      _log('ad_requested', {'placement': placement});
  void adWatched(String placement) =>
      _log('ad_watched', {'placement': placement});
  void adFailed(String placement, String reason) =>
      _log('ad_failed', {'placement': placement, 'reason': reason});

  // ── Localization ────────────────────────────────────────────────────────────
  /// Record the EFFECTIVE in-app language as GA4 user properties, so every
  /// metric can be segmented by the language the player actually sees — not just
  /// GA4's built-in device-language dimension (which the in-app picker overrides).
  ///   app_language   = resolved language code (en/de/it/…)
  ///   language_source = 'explicit' (picked in Settings) | 'system' (device
  ///                     default, supported) | 'fallback' (device default not
  ///                     supported → English). So "English default" = app_language
  ///                     en with source system/fallback vs an explicit en pick.
  void setAppLanguage(String code, String source) {
    final fa = _fa;
    if (fa == null) return;
    fa.setUserProperty(name: 'app_language', value: code).catchError((_) {});
    fa.setUserProperty(name: 'language_source', value: source).catchError((_) {});
  }

  // ── Social: Guilds ──────────────────────────────────────────────────────────
  /// A guild interaction. [action] = join | create | leave | donate |
  /// war_enlist | war_attack | boss_hit. [amount] is the gold/CP/damage where
  /// relevant (null otherwise).
  void guildAction(String action, {int? amount}) =>
      _log('guild_action', {'action': action, 'amount': amount});

  // ── PvP ─────────────────────────────────────────────────────────────────────
  /// One PvP arena match result. [ratingDelta] is the rating change (±),
  /// [league] the player's league bucket.
  void pvpMatch({required bool win, int? ratingDelta, String? league}) => _log(
      'pvp_match',
      {'result': win ? 'win' : 'loss', 'rating_delta': ratingDelta, 'league': league});

  // ── Pets ────────────────────────────────────────────────────────────────────
  /// A pet interaction. [action] = recruit | evolve | equip.
  void petAction(String action, String petId, {int? level}) =>
      _log('pet_action', {'action': action, 'pet': petId, 'level': level});

  // ── Alt modes (dungeon / boss rush / tower / gauntlet) ──────────────────────
  /// Player entered an alt mode run. [mode] = dungeon | boss_rush | tower |
  /// gauntlet; [tier] the difficulty tier where applicable.
  void modeEntered(String mode, {int? tier}) =>
      _log('mode_entered', {'mode': mode, 'tier': tier});

  /// An alt mode run ended. [cleared] = full clear vs fled/died; [depth] the
  /// floor/wave/boss reached; [rank] an end rank (A/S/…) where the mode has one.
  void modeCompleted(String mode, {bool? cleared, int? depth, String? rank}) =>
      _log('mode_completed',
          {'mode': mode, 'cleared': cleared, 'depth': depth, 'rank': rank});

  // ── Expeditions ─────────────────────────────────────────────────────────────
  /// An expedition interaction. [action] = dispatch | collect.
  void expedition(String action, {String? location}) =>
      _log('expedition', {'action': action, 'location': location});
}
