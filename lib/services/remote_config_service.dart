import 'package:firebase_remote_config/firebase_remote_config.dart';

/// Thin wrapper over Firebase Remote Config for **live balance tuning** — the
/// mechanism that lets us adjust difficulty/economy in small increments from a
/// dashboard WITHOUT shipping a new build.
///
/// Every knob's default equals the current in-code constant, so the game plays
/// identically until an override is published. It's a safe no-op when Firebase
/// is unavailable (Windows/desktop), offline, or a key is unset, and fetch is
/// best-effort — it can never throw into gameplay.
///
/// Keys (publish these in the Firebase console → Remote Config):
///   enemy_hp_mult            (default 1.0)  global enemy HP dial, all modes
///   enemy_atk_mult           (default 1.0)  global enemy attack dial, all modes
///   campaign_ramp_step       (default 0.15) within-cycle difficulty ramp/step
///   campaign_ramp_phasein    (default 20)   stage by which the ramp is full
///   gold_mult                (default 1.0)  global gold reward dial
///   xp_mult                  (default 1.0)  global XP reward dial
///   dungeon_hp_mult          (default 1.0)  Dungeon-only enemy HP dial
///   dungeon_atk_mult         (default 1.0)  Dungeon-only enemy attack dial
///   boss_rush_hp_mult        (default 1.0)  Boss Rush-only boss HP dial
///   boss_rush_atk_mult       (default 1.0)  Boss Rush-only boss attack dial
///   gauntlet_hp_mult         (default 1.0)  Gauntlet-only enemy HP dial
///   gauntlet_atk_mult        (default 1.0)  Gauntlet-only enemy attack dial
///   telemetry_enabled        (default false) write fight telemetry to Firestore
///   telemetry_sample_pct     (default 100)   % of fights to record when enabled
class RemoteConfigService {
  RemoteConfigService._();
  static final RemoteConfigService instance = RemoteConfigService._();

  FirebaseRemoteConfig? _rc;

  // Defaults mirror the hardcoded constants — identity behavior when unset.
  static const Map<String, Object> _defaults = <String, Object>{
    'enemy_hp_mult': 1.0,
    'enemy_atk_mult': 1.0,
    'campaign_ramp_step': 0.15,
    'campaign_ramp_phasein': 20.0,
    'gold_mult': 1.0,
    'xp_mult': 1.0,
    'dungeon_hp_mult': 1.0,
    'dungeon_atk_mult': 1.0,
    'boss_rush_hp_mult': 1.0,
    'boss_rush_atk_mult': 1.0,
    'gauntlet_hp_mult': 1.0,
    'gauntlet_atk_mult': 1.0,
    // Trash ATK multiplier — now neutral (1.0); enemy threat is set by the
    // relative threat floor (enemy_threat_pct) in game_state, not this flat mult.
    'trash_atk_mult': 1.0,
    // Relative difficulty (enemy stats scale to the hero, D4-style):
    //  • target_fight_rounds — base fight length; enemy HP floored to this many
    //    rounds of the hero's damage-per-round (per-tier ramp + boss mult in code).
    //  • enemy_threat_pct — base enemy damage per hit as a fraction of the hero's
    //    max HP (per-tier ramp + boss mult in code), so fights stay threatening at
    //    any gear level without ever one-shotting.
    // NB: the floor/ceiling anchor (avgHeroHit) runs ~2.6× under real damage/
    // round, so target_fight_rounds is tuned ~2.6× high in RC (≈21) → ~8 real
    // rounds. In-app default stays 8 for safety if RC is unreachable.
    'target_fight_rounds': 8.0,
    'enemy_threat_pct': 0.03,
    'top_rarity_drop_mult': 1.0,
    // PvP: scale the HERO's outgoing damage down so the attacker can't burst a
    // rival's HP in 1-2 rounds (matches only the visible fight). 0.01 = -99%.
    // NB: for strong builds the per-hit CAP below is the binding limit, not this
    // — the % mainly protects weaker builds from over-nerf.
    'pvp_hero_dmg_mult': 0.01,
    // PvP: hard cap on a single hit as a fraction of the foe's max HP — THE main
    // fight-length lever. NB the hero lands ~3-4 hits/round, so effective damage
    // ≈ 3.5× this per round; 0.04 → ~7-round fights (was 0.10 → ~3-4).
    'pvp_max_hit_fraction': 0.04,
    // PvP: the rival's per-hit attack as a fraction of ITS (player-scaled) HP, so
    // it actually threatens back through the hero's armor. 0.045 barely dented a
    // built hero (ended 100% HP); 0.12 makes matches a real risk.
    'pvp_foe_atk_fraction': 0.12,
    // Telemetry — OFF by default so a normal/production build never writes.
    // Flip on in the console for closed testing (optionally target by version).
    'telemetry_enabled': false,
    'telemetry_sample_pct': 100.0,
    // Promo codes — a JSON map of CODE → reward, redeemed in Settings. Edit in
    // the console to add/expire codes without a rebuild. Example:
    //   {"ZETAPLAYTEST":{"zcoins":500,"gold":100000,"expires":"2026-12-05"}}
    'promo_codes': '{}',
  };

  Future<void> init(FirebaseRemoteConfig rc) async {
    _rc = rc;
    try {
      await rc.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 8),
        // Poll at most hourly — plenty for balance tuning, and keeps clients
        // from hammering the service. (Console "Publish" still lands within
        // this window on the next fetch.)
        minimumFetchInterval: const Duration(hours: 1),
      ));
      await rc.setDefaults(_defaults);
      await rc.fetchAndActivate();
    } catch (_) {
      // Keep in-code defaults; never block startup on config.
    }
  }

  // NB: getDouble/getBool return 0/false for a key that is in NEITHER the remote
  // config NOR the in-app defaults (source == valueStatic). That silently zeroed
  // any dial missing from [_defaults] (e.g. target_fight_rounds, trash_atk_mult),
  // disabling it. So we explicitly fall back to the code default on valueStatic.
  double _d(String key, double fallback) {
    final rc = _rc;
    if (rc == null) return fallback;
    try {
      final v = rc.getValue(key);
      if (v.source == ValueSource.valueStatic) return fallback;
      return v.asDouble();
    } catch (_) {
      return fallback;
    }
  }

  bool _b(String key, bool fallback) {
    final rc = _rc;
    if (rc == null) return fallback;
    try {
      final v = rc.getValue(key);
      if (v.source == ValueSource.valueStatic) return fallback;
      return v.asBool();
    } catch (_) {
      return fallback;
    }
  }

  String _s(String key, String fallback) {
    final rc = _rc;
    if (rc == null) return fallback;
    try {
      final v = rc.getValue(key);
      if (v.source == ValueSource.valueStatic) return fallback;
      final s = v.asString();
      return s.isEmpty ? fallback : s;
    } catch (_) {
      return fallback;
    }
  }

  // ── Difficulty (applied in EnemyData.enemyForStage → all battle modes) ──────
  double get enemyHpMult         => _d('enemy_hp_mult', 1.0);
  double get enemyAtkMult        => _d('enemy_atk_mult', 1.0);
  double get campaignRampStep    => _d('campaign_ramp_step', 0.15);
  double get campaignRampPhaseIn => _d('campaign_ramp_phasein', 20.0);
  // Trash-only ATK multiplier — applied ONLY to non-boss campaign enemies (see
  // EnemyData.enemyForStage). Bosses are untouched (no boss-ATK bump). Telemetry
  // (build 287): non-boss fights ended at 99–100% HP 82% of the time, and even
  // on-level trash averaged ~96% min-HP — trash was toothless. This lifts trash
  // damage so regular fights carry real bite (~85–90% min-HP) without slowing
  // kills (HP is untouched, so time-to-kill is unchanged). 4.0 → 6.0 (build 318):
  // bumped for more trash bite; still unvalidated on on-level players (maxed
  // testers can't feel it). Tune live via the `trash_atk_mult` Remote Config key
  // — no rebuild needed. Now NEUTRAL (1.0): enemy threat comes from the relative
  // threat floor (enemyThreatPct), not this flat mult. Still applied to abyss trash.
  double get trashAtkMult        => _d('trash_atk_mult', 1.0);

  // Relative difficulty — enemy stats scale to the hero (D4-style), so content
  // never trivializes with gear and tiers define the challenge.
  //  • targetFightRounds: base fight length; enemy HP floored to this many rounds
  //    of the hero's damage-per-round (+per-tier ramp, +boss mult in game_state).
  //  • enemyThreatPct: base enemy damage per hit as a fraction of hero max HP
  //    (+per-tier ramp, +boss mult), so fights stay threatening at any gear level.
  // Set either to 0 to disable that half. Tune live, re-pull ZBAL.
  // Defaults raised (build 349) off 2026-11-15 telemetry: the AGGREGATE showed 0
  // deaths / median 2-round fights / 100% end-HP, so these were set to 18 / 0.05.
  // Build 403 re-analysis (cohort-filtered) revealed the aggregate was CONTAMINATED
  // by dev/maxed accounts (42/110 sessions were level 300+, 65/110 beat the whole
  // campaign). The REAL new-player cohort (33 sessions, lvl≤30, tier 0) already
  // fought ~5-6 rounds and bosses ended at ~53% HP — i.e. tier 0 was NOT trivial;
  // the triviality is an over-geared-replay artifact. So 0.05 base would over-
  // punish the exact cohort that's churning (bosses = base×1.5 = 0.075/hit over a
  // now-longer fight → risked lethal stage-4 bosses). Re-tuned to be gentle at
  // tier 0 and ramp HARD into the over-geared tiers (via kThreatPctPerTier below):
  //   enemyThreatPct 0.05 → 0.04 (tier-0 boss 0.06/hit — a measured +33% over the
  //     pre-349 0.03 baseline, not +67%); kThreatPctPerTier 0.006 → 0.010 so the
  //     frontier still reaches the 0.12 one-shot cap by ~tier 4-5.
  //   targetFightRounds 18 → 15 (~6 real rounds at tier 0 ≈ new players' natural
  //     length, so the floor barely extends their fights, while still flooring the
  //     over-geared 2-round stomps up). Watch the lvl≤30 cohort on the next pull.
  double get targetFightRounds   => _d('target_fight_rounds', 15.0);
  double get enemyThreatPct      => _d('enemy_threat_pct', 0.04);
  // Extra rounds above the floor that cap a fight's length. Enemy HP is clamped
  // to [floor, floor+band] rounds of the hero's damage, so naturally-tanky
  // content can't produce 30-40 round grinds. 0 = no ceiling (floor only).
  double get fightRoundsBand     => _d('fight_rounds_band', 4.0);
  // Scales the post-Mythic (Ascended/Primordial/Eternal/Transcendent) boss-drop
  // odds live. 1.0 = designed rate; raise to make the chase easier.
  double get topRarityDropMult   => _d('top_rarity_drop_mult', 1.0);

  // ── Economy (applied in the battle reward path) ─────────────────────────────
  double get goldMult => _d('gold_mult', 1.0);
  double get xpMult   => _d('xp_mult', 1.0);

  // ── Per-mode difficulty dials (multiply on top of each mode's own curve) ────
  double get dungeonHpMult    => _d('dungeon_hp_mult', 1.0);
  double get dungeonAtkMult   => _d('dungeon_atk_mult', 1.0);
  double get bossRushHpMult   => _d('boss_rush_hp_mult', 1.0);
  double get bossRushAtkMult  => _d('boss_rush_atk_mult', 1.0);
  /// Anti-one-shot: a single Boss Rush hit can't remove more than this fraction
  /// of the hero's max HP (so a full-HP hero always survives ≥1 blow and can
  /// react/heal). Set 0 to disable the cap. Tier ATK scaling was bursting heroes
  /// down on boss 1 at mid tiers — this caps the single hit; sustained DPS is
  /// unchanged. Live-tunable; raise toward 1.0 to soften the cap, lower to harden it.
  double get bossRushMaxHitPct => _d('boss_rush_max_hit_pct', 0.5);
  double get gauntletHpMult   => _d('gauntlet_hp_mult', 1.0);
  double get gauntletAtkMult  => _d('gauntlet_atk_mult', 1.0);

  // ── PvP tuning ──────────────────────────────────────────────────────────────
  // Multiplier on the hero's outgoing damage during a PvP match (1.0 = full,
  // 0.10 = -90%). Compresses burst so matches are contested, not 1-2 round
  // one-shots. Tune from PvP telemetry without a rebuild.
  double get pvpHeroDmgMult    => _d('pvp_hero_dmg_mult', 0.01);
  double get pvpMaxHitFraction => _d('pvp_max_hit_fraction', 0.04);
  double get pvpFoeAtkFraction => _d('pvp_foe_atk_fraction', 0.12);

  // ── Telemetry (runtime gate for fight telemetry → Firestore) ────────────────
  bool   get telemetryEnabled   => _b('telemetry_enabled', false);
  double get telemetrySamplePct => _d('telemetry_sample_pct', 100.0);

  // ── Promo codes — JSON map {CODE: {zcoins, gold, …, expires}} ───────────────
  String get promoCodesJson => _s('promo_codes', '{}');
}
