import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/routing/app_router.dart';
import '../widgets/game_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/bestiary_data.dart';
import '../models/cc_tracker.dart';
import '../models/mode_combat.dart';
import '../models/damage_type.dart';
import '../models/dnd_class.dart';
import '../models/guild.dart';
import '../models/guild_castle.dart';
import '../models/hero_ability.dart';
import '../models/pvp.dart';
import '../services/auth_service.dart';
import '../services/game_state.dart';
import '../services/guild_service.dart';
import '../theme/app_theme.dart';
import '../widgets/arena_ability_effect.dart';
import '../widgets/battle_arena.dart';
import '../widgets/pixel_castle.dart';
import '../widgets/currency_icon.dart';
import '../widgets/battle_split_panel.dart';
import '../widgets/battle_sprites.dart';
import '../widgets/pixel_health_bar.dart';
import '../widgets/snake_loader.dart';
import '../l10n/app_localizations.dart';
import '../services/analytics_service.dart';

class GuildScreen extends StatefulWidget {
  const GuildScreen({super.key});

  @override
  State<GuildScreen> createState() => _GuildScreenState();
}

class _GuildScreenState extends State<GuildScreen> {
  final _guildService = GuildService();
  final _authService  = AuthService();
  final _chatCtrl     = TextEditingController();

  Guild?  _guild;
  bool    _loading = true;
  List<Guild> _publicGuilds = [];
  int _bossAttacksToday = 0;
  static const _maxBossAttacks = 3;
  bool _inBossFight = false;
  int _bossFightDamage = 0;

  bool _loaded = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded) {
      _loaded = true;
      _load();
    }
  }

  @override
  void dispose() {
    _chatCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      await _doLoad().timeout(const Duration(seconds: 5));
    } catch (_) {
      // Safety fallback — show dev guilds
      final game = GameStateProvider.of(context);
      _publicGuilds = _generateDevGuilds(game);
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _doLoad() async {
    final game = GameStateProvider.of(context);
    if (game.guildId != null) {
      if (game.guildId!.startsWith('dev_guild_')) {
        final devGuilds = _generateDevGuilds(game);
        _guild = devGuilds.where((g) => g.id == game.guildId).firstOrNull;
        if (_guild != null) {
          _guild!.members.add(GuildMember(
            userId: 'local_player',
            name: game.hero.name,
            heroClass: game.hero.heroClass.name,
            level: game.hero.level,
            lastActive: DateTime.now(),
          ));
          _guild!.weeklyBoss ??= GuildBoss.generate(_guild!.memberCount, _guild!.level, heroDmgPerRound: game.heroDmgPerRound);
        }
        if (_guild == null) {
          // Dev guild id is out of range (shouldn't happen) — safe to clear.
          game.guildId = null;
          game.saveToLocal();
        }
      } else if (GuildService.isAvailable) {
        try {
          _guild = await _guildService.fetchGuild(game.guildId!)
              .timeout(const Duration(seconds: 3));
          // Only a DEFINITIVE "guild no longer exists" (a successful fetch that
          // returns null) removes membership. A timeout/network error must NOT
          // kick the player out of their guild. Show a prompt rather than
          // silently wiping membership — the user may want to investigate.
          if (_guild == null && mounted) {
            final leave = await showDialog<bool>(
              context: context,
              barrierDismissible: false,
              builder: (ctx) => AlertDialog(
                backgroundColor: const Color(0xFF1a1a2e),
                title: const Text('Guild Not Found',
                    style: TextStyle(color: Color(0xFFddbb44), fontWeight: FontWeight.bold)),
                content: const Text(
                  'Your guild could not be found on the server. It may have been deleted, or the data may not have saved correctly.\n\nLeave guild and start fresh?',
                  style: TextStyle(color: Color(0xFFaabbcc)),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx, false),
                    child: const Text('Keep Waiting', style: TextStyle(color: Color(0xFF88aacc))),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(ctx, true),
                    child: const Text('Leave Guild', style: TextStyle(color: Color(0xFFcc4444))),
                  ),
                ],
              ),
            );
            if (leave == true) {
              game.guildId = null;
              game.saveToLocal();
            }
          }
        } catch (_) {
          _guild = null; // transient — keep membership, just can't show it now
        }
      }
    }
    if (_guild == null) {
      _publicGuilds = _generateDevGuilds(game);
    }
  }

  List<Guild> _generateDevGuilds(GameState game) {
    // Fixed seed so the placeholder guilds (and the one you joined) are stable
    // across reloads instead of regenerating differently each time.
    final rng = Random(0xC0FFEE);
    final level = game.hero.level;
    final guildNames = [
      'Iron Wolves', 'Shadow Covenant', 'Golden Dawn',
      'Void Reapers', 'Storm Legion', 'Crimson Order',
    ];
    final icons = ['⚔', '🛡', '👑', '🌑', '⚡', '🔥'];

    return List.generate(3, (gi) {
      final memberCount = 12 + rng.nextInt(9); // 12-20 members
      final gLevel = (level ~/ 5).clamp(1, 20) + rng.nextInt(3);
      final members = List.generate(memberCount, (mi) {
        final cls = DndClass.values[rng.nextInt(DndClass.values.length)];
        final mLevel = (level + rng.nextInt(11) - 5).clamp(1, 200);
        final name = _randomBotPlayerName(rng);
        return GuildMember(
          userId: 'dev_${gi}_$mi',
          name: name,
          heroClass: cls.name,
          level: mLevel,
          role: mi == 0 ? GuildRole.leader : mi < 3 ? GuildRole.officer : GuildRole.member,
          weeklyDamage: rng.nextInt(5000) * mLevel,
          totalDonated: rng.nextInt(10000),
          guildCoins: rng.nextInt(200),
          lastActive: DateTime.now().subtract(Duration(hours: rng.nextInt(48))),
        );
      });
      return Guild(
        id: 'dev_guild_$gi',
        name: guildNames[gi],
        leaderId: members.first.userId,
        description: 'A mighty guild seeking new champions.',
        icon: icons[gi],
        level: gLevel,
        xp: rng.nextInt(gLevel * 500),
        members: members,
        createdAt: DateTime.now().subtract(Duration(days: 10 + rng.nextInt(30))),
      );
    });
  }

  static String _randomBotPlayerName(Random rng) {
    const first = ['Shadow', 'Iron', 'Frost', 'Storm', 'Ember', 'Ash',
      'Dusk', 'Tide', 'Gale', 'Cinder', 'Vale', 'Thorn',
      'Blaze', 'Stone', 'Void', 'Dark', 'Grim', 'Rune', 'Silver', 'Wild'];
    const last = ['hunter', 'ward', 'blade', 'born', 'seeker', 'lord',
      'walker', 'rider', 'fist', 'mage', 'guard', 'caller',
      'fury', 'strike', 'warden', 'claw', 'eye', 'reaver', 'bane', 'forge'];
    return '${first[rng.nextInt(first.length)]}${last[rng.nextInt(last.length)]}';
  }

  @override
  Widget build(BuildContext context) {
    final game = GameStateProvider.of(context);

    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      appBar: AppBar(
        title: Text(_guild?.name ?? AppLocalizations.of(context).guildTitle,
            style: AppTheme.pixelHeading(fontSize: 14, letterSpacing: 2)),
        actions: [
          if (_guild != null)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Text('🪙', style: TextStyle(fontSize: 14)),
                const SizedBox(width: 4),
                Text('${game.guildCoins}',
                    style: GoogleFonts.rajdhani(
                        fontSize: 15, fontWeight: FontWeight.bold,
                        color: AppTheme.accentGold)),
              ]),
            ),
        ],
      ),
      body: RefreshIndicator(
        color: AppTheme.accentGold,
        backgroundColor: const Color(0xFF2A2623),
        onRefresh: () => _load(),
        child: _loading
            ? const Center(child: SnakeLoader())
            : _guild != null
                ? _buildGuildView(game)
                : SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: _buildNoGuild(game)),
      ),
    );
  }

  // ── No Guild — Create or Join ──────────────────────────────────────────────

  Widget _buildNoGuild(GameState game) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('⚔', style: TextStyle(fontSize: 48), textAlign: TextAlign.center),
          const SizedBox(height: 12),
          Text(AppLocalizations.of(context).guildJoinTitle,
              style: AppTheme.pixelHeading(fontSize: 17, letterSpacing: 2),
              textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Text(
            AppLocalizations.of(context).guildJoinBlurb,
            style: TextStyle(fontSize: 12, color: AppTheme.textMuted, height: 1.5),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),

          // Create
          SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: () => _showCreateDialog(game),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accentGold.withValues(alpha: 0.15),
                foregroundColor: AppTheme.accentGold,
                side: const BorderSide(color: AppTheme.accentGold),
              ),
              child: Text(AppLocalizations.of(context).guildCreate,
                  style: AppTheme.pixelHeading(fontSize: 13, letterSpacing: 2, color: AppTheme.accentGold)),
            ),
          ),
          const SizedBox(height: 20),

          // Public guilds
          Text(AppLocalizations.of(context).guildPublic,
              style: AppTheme.pixelHeading(fontSize: 11, letterSpacing: 2, color: AppTheme.textMuted)),
          const SizedBox(height: 8),
          if (_publicGuilds.isEmpty)
            Text(AppLocalizations.of(context).guildNoGuilds,
                style: TextStyle(fontSize: 12, color: AppTheme.textMuted))
          else
            ..._publicGuilds.map((g) => _GuildListTile(
              guild: g,
              onJoin: () => _joinGuild(game, g),
            )),
        ],
      ),
    );
  }

  Future<void> _showCreateDialog(GameState game) async {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.cardBg,
        title: Text(AppLocalizations.of(ctx).guildCreateTitle, style: AppTheme.pixelHeading(fontSize: 14, color: AppTheme.accentGold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              maxLength: 20,
              style: const TextStyle(color: AppTheme.textLight),
              decoration: InputDecoration(
                labelText: AppLocalizations.of(ctx).guildNameLabel,
                labelStyle: const TextStyle(color: AppTheme.textMuted),
              ),
            ),
            TextField(
              controller: descCtrl,
              maxLength: 50,
              style: const TextStyle(color: AppTheme.textLight),
              decoration: InputDecoration(
                labelText: AppLocalizations.of(ctx).guildDescLabel,
                labelStyle: const TextStyle(color: AppTheme.textMuted),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false),
              child: Text(AppLocalizations.of(ctx).csCancel, style: const TextStyle(color: AppTheme.textMuted))),
          TextButton(onPressed: () => Navigator.pop(ctx, true),
              child: Text(AppLocalizations.of(ctx).guildCreateBtn, style: const TextStyle(color: AppTheme.accentGold))),
        ],
      ),
    );

    if (result != true || nameCtrl.text.trim().isEmpty) return;

    setState(() => _loading = true);
    try {
      final user = _authService.currentUser ?? await _authService.signInAnonymously();
      if (user == null) return;
      final guild = await _guildService.createGuild(
        name: nameCtrl.text.trim(),
        leaderId: user.uid,
        leaderName: game.hero.name,
        leaderClass: game.hero.heroClass.name,
        leaderLevel: game.hero.level,
        description: descCtrl.text.trim(),
      );
      game.guildId = guild.id;
      game.saveToLocal();
      _guild = guild;
      AnalyticsService.instance.guildAction('create');
    } catch (_) {}
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _joinGuild(GameState game, Guild guild) async {
    setState(() => _loading = true);

    // Dev guilds — join locally without Firestore
    if (guild.id.startsWith('dev_guild_')) {
      final me = GuildMember(
        userId: 'local_player',
        name: game.hero.name,
        heroClass: game.hero.heroClass.name,
        level: game.hero.level,
        lastActive: DateTime.now(),
      );
      guild.members.add(me);
      game.guildId = guild.id;
      game.saveToLocal();
      _guild = guild;
      AnalyticsService.instance.guildAction('join');
      // Generate weekly boss for dev guild
      if (guild.weeklyBoss == null) {
        guild.weeklyBoss = GuildBoss.generate(guild.memberCount, guild.level, heroDmgPerRound: game.heroDmgPerRound);
      }
      if (mounted) setState(() => _loading = false);
      return;
    }

    try {
      final user = _authService.currentUser ?? await _authService.signInAnonymously();
      if (user == null) return;
      final member = GuildMember(
        userId: user.uid,
        name: game.hero.name,
        heroClass: game.hero.heroClass.name,
        level: game.hero.level,
        lastActive: DateTime.now(),
      );
      final ok = await _guildService.joinGuild(guild.id, member);
      if (ok) {
        game.guildId = guild.id;
        game.saveToLocal();
        _guild = await _guildService.fetchGuild(guild.id);
        AnalyticsService.instance.guildAction('join');
      }
    } catch (_) {}
    if (mounted) setState(() => _loading = false);
  }

  // ── Guild View ─────────────────────────────────────────────────────────────

  Widget _buildGuildView(GameState game) {
    final guild = _guild!;
    final boss = guild.weeklyBoss;

    return DefaultTabController(
      length: 6,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelColor: AppTheme.accentGold,
            unselectedLabelColor: AppTheme.textMuted,
            indicatorColor: AppTheme.accentGold,
            tabs: [
              Tab(child: Row(mainAxisSize: MainAxisSize.min, children: [const GameIcon(GameIconType.scroll,      size: 14, color: Colors.white54), const SizedBox(width: 4), Text(AppLocalizations.of(context).guildTabInfo)])),
              Tab(child: Row(mainAxisSize: MainAxisSize.min, children: [const GameIcon(GameIconType.castle,       size: 14, color: Colors.white54), const SizedBox(width: 4), Text(AppLocalizations.of(context).guildTabCastle)])),
              Tab(child: Row(mainAxisSize: MainAxisSize.min, children: [const GameIcon(GameIconType.dragonSkull, size: 14, color: Colors.white54), const SizedBox(width: 4), Text(AppLocalizations.of(context).guildTabBoss)])),
              Tab(child: Row(mainAxisSize: MainAxisSize.min, children: [const GameIcon(GameIconType.swords,     size: 14, color: Colors.white54), const SizedBox(width: 4), Text(AppLocalizations.of(context).guildTabWar)])),
              Tab(child: Row(mainAxisSize: MainAxisSize.min, children: [const GameIcon(GameIconType.bubble,      size: 14, color: Colors.white54), const SizedBox(width: 4), Text(AppLocalizations.of(context).guildTabChat)])),
              Tab(child: Row(mainAxisSize: MainAxisSize.min, children: [const GameIcon(GameIconType.shopBag,     size: 14, color: Colors.white54), const SizedBox(width: 4), Text(AppLocalizations.of(context).guildTabShop)])),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildInfoTab(game, guild),
                _buildCastleTab(game, guild),
                _buildBossTab(game, guild, boss),
                _buildWarTab(context, game, guild),
                _buildChatTab(game, guild),
                _buildShopTab(game),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Castle Construction Tab ──────────────────────────────────────────────────

  Widget _buildCastleTab(GameState game, Guild guild) {
    final castle = guild.castle;
    final tint = PixelCastle.tintForGuildId(guild.id);
    final buffs = GuildBuffs.fromCastle(castle,
        activeThisWeek: guild.memberCount);
    // Keep the live gold bonus in sync while viewing the guild.
    WidgetsBinding.instance.addPostFrameCallback((_) => game.setGuildBuffs(buffs));

    final goldPerCP = castle.goldPerCP;
    final canContribute = !castle.isMaxTier;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Castle art + tier.
        Center(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF17150E),
              border: Border.all(color: AppTheme.cardBorder),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(children: [
              PixelCastle(tier: castle.tier, guildTint: tint, size: 160, animate: castle.isMaxTier),
              const SizedBox(height: 8),
              Text(AppLocalizations.of(context).guildCastleTier(castle.tier),
                  style: AppTheme.pixelHeading(fontSize: 14, color: AppTheme.accentGold, letterSpacing: 2)),
            ]),
          ),
        ),
        const SizedBox(height: 14),

        // Progress to next tier.
        if (!castle.isMaxTier) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppLocalizations.of(context).guildProgressTier(castle.tier + 1),
                  style: const TextStyle(fontSize: 13, color: AppTheme.textLight)),
              Text(AppLocalizations.of(context).guildCpProgress(castle.storedCP, castle.cpToNextTier),
                  style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: castle.progress,
              minHeight: 12,
              backgroundColor: AppTheme.darkBg,
              valueColor: const AlwaysStoppedAnimation(AppTheme.accentGold),
            ),
          ),
          const SizedBox(height: 4),
          Text(AppLocalizations.of(context).guildNext(GuildBuffs.headlineFor(castle.tier + 1)),
              style: const TextStyle(fontSize: 12, color: Color(0xFF88ccff))),
        ] else
          Text(AppLocalizations.of(context).guildCitadelComplete,
              style: AppTheme.pixelHeading(fontSize: 12, color: AppTheme.accentGoldBright),
              textAlign: TextAlign.center),
        const SizedBox(height: 16),

        // Contribute.
        if (canContribute) ...[
          Text(AppLocalizations.of(context).guildContributeGold,
              style: AppTheme.pixelHeading(fontSize: 11, letterSpacing: 2, color: AppTheme.accentGold)),
          const SizedBox(height: 4),
          Text(AppLocalizations.of(context).guildContributeInfo(AppTheme.fmtNumber(goldPerCP), CastleTier.dailyCpCap),
              style: const TextStyle(fontSize: 12, color: AppTheme.textMuted, height: 1.4)),
          const SizedBox(height: 10),
          Row(children: [
            for (final cp in const [10, 25, 50, 100]) ...[
              Expanded(child: _CpButton(
                cp: cp,
                goldCost: cp * goldPerCP,
                enabled: game.gold >= cp * goldPerCP,
                onTap: () => _contributeConstruction(game, guild, cp * goldPerCP),
              )),
              if (cp != 100) const SizedBox(width: 6),
            ],
          ]),
        ],
        const SizedBox(height: 18),

        // Active castle benefits.
        Text(AppLocalizations.of(context).guildActiveBenefits,
            style: AppTheme.pixelHeading(fontSize: 11, letterSpacing: 2, color: AppTheme.accentGold)),
        const SizedBox(height: 8),
        for (var t = 2; t <= castle.tier; t++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(children: [
              const Text('✓ ', style: TextStyle(color: Color(0xFF44cc88), fontSize: 13)),
              Expanded(child: Text(GuildBuffs.headlineFor(t),
                  style: const TextStyle(fontSize: 12, color: AppTheme.textLight))),
            ]),
          ),
        if (castle.tier < 2)
          Text(AppLocalizations.of(context).guildContributeHint,
              style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
      ],
    );
  }

  Future<void> _contributeConstruction(GameState game, Guild guild, int goldCost) async {
    if (game.gold < goldCost) return;
    if (guild.id.startsWith('dev_guild_')) {
      // Local dev guild — apply immediately for preview.
      final gained = guild.castle.addCP(goldCost ~/ guild.castle.goldPerCP);
      game.gold -= goldCost;
      game.setGuildBuffs(GuildBuffs.fromCastle(guild.castle, activeThisWeek: guild.memberCount));
      if (mounted) setState(() {});
      if (gained > 0 && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(AppLocalizations.of(context).guildCastleAdvanced(guild.castle.tier)),
          backgroundColor: AppTheme.panelBg));
      }
      return;
    }
    final res = await _guildService.contributeConstruction(
        guild.id, _authService.currentUser!.uid, game.hero.name, goldCost);
    if (res == null) return;
    if (res.capReached) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(AppLocalizations.of(context).guildCapReached),
          behavior: SnackBarBehavior.floating));
      }
      return;
    }
    if (res.cpAdded > 0) {
      game.gold -= res.goldSpent;
      _guild = await _guildService.fetchGuild(guild.id);
      if (_guild != null) {
        game.setGuildBuffs(GuildBuffs.fromCastle(_guild!.castle, activeThisWeek: _guild!.memberCount));
      }
      if (mounted) {
        setState(() {});
        if (res.tiersGained > 0) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(AppLocalizations.of(context).guildCastleAdvanced(res.newTier)),
            backgroundColor: AppTheme.panelBg));
        }
      }
    }
  }

  // ── Info Tab ───────────────────────────────────────────────────────────────

  Widget _buildInfoTab(GameState game, Guild guild) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Guild header
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.cardBg,
              border: Border.all(color: AppTheme.accentGold.withValues(alpha: 0.4)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Text(guild.icon, style: const TextStyle(fontSize: 32)),
                const SizedBox(width: 12),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(guild.name.toUpperCase(),
                        style: AppTheme.pixelHeading(fontSize: 15, color: AppTheme.accentGold, letterSpacing: 1)),
                    if (guild.description.isNotEmpty)
                      Text(guild.description,
                          style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                    const SizedBox(height: 4),
                    Text(AppLocalizations.of(context).guildLevelMembers(guild.level, guild.memberCount, guild.maxMembers),
                        style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                  ],
                )),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Bonuses
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF0d1020),
              border: Border.all(color: AppTheme.cardBorder),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _BonusChip('💰', AppLocalizations.of(context).guildBonusGold(((guild.goldBonus - 1) * 100).round())),
                _BonusChip('✨', AppLocalizations.of(context).guildBonusXp(((guild.xpBonus - 1) * 100).round())),
                _BonusChip('⚡', AppLocalizations.of(context).guildBonusIdle(((guild.idleBonus - 1) * 100).round())),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Guild XP progress
          Row(children: [
            Expanded(child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: guild.xp / guild.xpToNextLevel,
                minHeight: 6,
                backgroundColor: AppTheme.cardBorder,
                valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF9966ff)),
              ),
            )),
            const SizedBox(width: 8),
            Text(AppLocalizations.of(context).guildXpProgress(guild.xp, guild.xpToNextLevel),
                style: const TextStyle(fontSize: 9, color: AppTheme.textMuted)),
          ]),
          const SizedBox(height: 10),

          // Donate gold button
          GestureDetector(
            onTap: game.gold >= 1000 ? () => _donateGold(game, 1000) : null,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: game.gold >= 1000
                    ? AppTheme.accentGold.withValues(alpha: 0.08)
                    : const Color(0xFF1a1a1a),
                border: Border.all(color: game.gold >= 1000
                    ? AppTheme.accentGold.withValues(alpha: 0.5)
                    : AppTheme.cardBorder),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(children: [
                const Text('💰', style: TextStyle(fontSize: 16)),
                const SizedBox(width: 8),
                Text(AppLocalizations.of(context).guildDonate1000,
                    style: AppTheme.pixelHeading(fontSize: 10, letterSpacing: 1,
                        color: game.gold >= 1000 ? AppTheme.accentGold : AppTheme.textMuted)),
                const Spacer(),
                Text(AppLocalizations.of(context).guildDonateReward,
                    style: TextStyle(fontSize: 9,
                        color: game.gold >= 1000 ? const Color(0xFF44cc88) : AppTheme.textMuted)),
              ]),
            ),
          ),
          const SizedBox(height: 10),

          // Unlocked perks
          if (guild.unlockedPerks.isNotEmpty) ...[
            Text(AppLocalizations.of(context).guildPerks, style: AppTheme.pixelHeading(fontSize: 11, letterSpacing: 2, color: AppTheme.textMuted)),
            const SizedBox(height: 6),
            Wrap(spacing: 6, runSpacing: 6, children: guild.unlockedPerks.map((p) =>
              Tooltip(message: p.description, child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF9966ff).withValues(alpha: 0.08),
                  border: Border.all(color: const Color(0xFF9966ff).withValues(alpha: 0.4)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('${p.icon} ${p.name}',
                    style: const TextStyle(fontSize: 10, color: Color(0xFF9966ff), fontWeight: FontWeight.bold)),
              )),
            ).toList()),
            const SizedBox(height: 6),
          ],
          if (guild.nextPerks.isNotEmpty) ...[
            ...guild.nextPerks.map((p) => Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Text(AppLocalizations.of(context).guildLockedPerk(p.levelRequired, p.name, p.description),
                  style: const TextStyle(fontSize: 9, color: AppTheme.textMuted)),
            )),
          ],
          const SizedBox(height: 14),

          // Members
          Text(AppLocalizations.of(context).guildMembers, style: AppTheme.pixelHeading(fontSize: 11, letterSpacing: 2, color: AppTheme.textMuted)),
          const SizedBox(height: 6),
          ...guild.members.map((m) {
            final isLeader = _authService.currentUser?.uid == guild.leaderId;
            final isSelf = _authService.currentUser?.uid == m.userId;
            final roleIcon = switch (m.role) {
              GuildRole.leader  => '👑',
              GuildRole.officer => '⚔',
              GuildRole.member  => '',
            };
            return Container(
              margin: const EdgeInsets.only(bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.cardBg,
                border: Border.all(color: AppTheme.cardBorder),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(children: [
                SizedBox(width: 24, height: 28,
                    child: StaticEnemySprite(spriteId: 'hero_${m.heroClass}', size: 24)),
                const SizedBox(width: 8),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$roleIcon ${m.name}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppTheme.textLight)),
                    Text(AppLocalizations.of(context).guildMemberLine(m.level, m.heroClass, m.role.name.toUpperCase(), m.totalDonated),
                        style: const TextStyle(fontSize: 9, color: AppTheme.textMuted)),
                  ],
                )),
                Text('🪙${m.guildCoins}', style: const TextStyle(fontSize: 10, color: AppTheme.accentGold)),
                if (isLeader && !isSelf) ...[
                  const SizedBox(width: 6),
                  GestureDetector(
                    onTap: () async {
                      final newRole = m.role == GuildRole.member ? GuildRole.officer : GuildRole.member;
                      await _guildService.promoteMember(guild.id, guild.leaderId, m.userId, newRole);
                      _guild = await _guildService.fetchGuild(guild.id);
                      if (mounted) setState(() {});
                    },
                    child: Icon(m.role == GuildRole.member ? Icons.arrow_upward : Icons.arrow_downward,
                        size: 14, color: const Color(0xFF9966ff)),
                  ),
                  const SizedBox(width: 4),
                  GestureDetector(
                    onTap: () async {
                      await _guildService.kickMember(guild.id, _authService.currentUser!.uid, m.userId);
                      _guild = await _guildService.fetchGuild(guild.id);
                      if (mounted) setState(() {});
                    },
                    child: const Icon(Icons.close, size: 14, color: Color(0xFFcc4444)),
                  ),
                ],
              ]),
            );
          }),
          const SizedBox(height: 14),

          // Leave button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => _leaveGuild(game),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFFcc4444),
                side: const BorderSide(color: Color(0xFFcc4444)),
              ),
              child: Text(AppLocalizations.of(context).guildLeave),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _donateGold(GameState game, int amount) async {
    if (game.gold < amount || game.guildId == null) return;
    game.gold -= amount;
    game.saveToLocal();
    AnalyticsService.instance.guildAction('donate', amount: amount);
    try {
      final user = _authService.currentUser;
      if (user == null) return;
      await _guildService.donateGold(game.guildId!, user.uid, amount);
      _guild = await _guildService.fetchGuild(game.guildId!);
      if (mounted) setState(() {});
    } catch (_) {}
  }

  Future<void> _leaveGuild(GameState game) async {
    if (game.guildId == null) return;
    setState(() => _loading = true);

    if (game.guildId!.startsWith('dev_guild_')) {
      game.guildId = null;
      game.saveToLocal();
      _guild = null;
      _publicGuilds = _generateDevGuilds(game);
      AnalyticsService.instance.guildAction('leave');
    } else {
      final user = _authService.currentUser;
      if (user == null) return;
      try {
        await _guildService.leaveGuild(game.guildId!, user.uid);
        game.guildId = null;
        game.saveToLocal();
        _guild = null;
        _publicGuilds = await _guildService.listGuilds();
        AnalyticsService.instance.guildAction('leave');
      } catch (_) {}
    }
    if (mounted) setState(() => _loading = false);
  }

  // ── Boss Tab ───────────────────────────────────────────────────────────────

  Widget _buildBossTab(GameState game, Guild guild, GuildBoss? boss) {
    if (boss == null) {
      return Center(child: Text(AppLocalizations.of(context).guildNoBoss, style: const TextStyle(color: AppTheme.textMuted)));
    }

    final sorted = [...guild.members]..sort((a, b) => b.weeklyDamage.compareTo(a.weeklyDamage));

    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          // Boss card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1a0a2a),
              border: Border.all(color: const Color(0xFFcc44ff).withValues(alpha: 0.5)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Text(AppLocalizations.of(context).guildWeeklyBoss, style: AppTheme.pixelHeading(
                    fontSize: 11, letterSpacing: 2, color: const Color(0xFFcc44ff))),
                const SizedBox(height: 10),
                SizedBox(height: 60, child: StaticEnemySprite(spriteId: boss.spriteId, size: 56)),
                const SizedBox(height: 8),
                Text(boss.name.toUpperCase(), style: AppTheme.pixelHeading(
                    fontSize: 17, color: const Color(0xFFcc44ff), letterSpacing: 1)),
                const SizedBox(height: 8),
                PixelHealthBar(current: boss.hp, max: boss.maxHp, height: 14),
                const SizedBox(height: 4),
                Text(AppLocalizations.of(context).guildBossHp(boss.hp, boss.maxHp),
                    style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
                if (boss.defeated) ...[
                  const SizedBox(height: 8),
                  Text(AppLocalizations.of(context).guildDefeated, style: AppTheme.pixelHeading(
                      fontSize: 13, color: const Color(0xFF44cc88))),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Last week's ranked reward, if unclaimed.
          if (game.hasGuildBossReward) ...[
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Rank = your finalized damage vs guildmates' weekly output.
                  final mine = game.guildBossPendingDmg;
                  var rank = 1;
                  for (final m in guild.members) {
                    if (m.userId == 'local_player') continue;
                    final mateDmg = m.level * 900 + (m.name.hashCode.abs() % 6000);
                    if (mateDmg > mine) rank++;
                  }
                  final r = game.claimGuildBossReward(rank);
                  if (r != null && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(AppLocalizations.of(context).guildBossRewardMsg(r['rank'] ?? 0, r['guildCoins'] ?? 0, r['gold'] ?? 0)),
                      duration: const Duration(seconds: 3)));
                    setState(() {});
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentGold.withValues(alpha: 0.18),
                  foregroundColor: AppTheme.accentGold,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  side: const BorderSide(color: AppTheme.accentGold),
                ),
                child: Text(AppLocalizations.of(context).guildClaimBossReward,
                    style: AppTheme.pixelHeading(fontSize: 12, color: AppTheme.accentGold)),
              ),
            ),
            const SizedBox(height: 12),
          ],

          // Attack button + attempts
          if (!boss.defeated) ...[
            Text(AppLocalizations.of(context).guildAttempts(_maxBossAttacks - _bossAttacksToday, _maxBossAttacks),
                style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
            const SizedBox(height: 6),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _bossAttacksToday < _maxBossAttacks ? () => _startBossFight(game, boss) : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B1A1A),
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppTheme.cardBg,
                  disabledForegroundColor: AppTheme.cardBorder,
                ),
                child: Text(
                  _bossAttacksToday >= _maxBossAttacks ? AppLocalizations.of(context).guildNoAttempts : AppLocalizations.of(context).guildChallengeBoss,
                  style: AppTheme.pixelHeading(fontSize: 13, letterSpacing: 2,
                      color: _bossAttacksToday >= _maxBossAttacks ? AppTheme.cardBorder : Colors.white)),
              ),
            ),
          ],
          const SizedBox(height: 14),

          // Damage leaderboard
          Text(AppLocalizations.of(context).guildDamageRanking, style: AppTheme.pixelHeading(
              fontSize: 11, letterSpacing: 2, color: AppTheme.textMuted)),
          const SizedBox(height: 6),
          ...sorted.asMap().entries.map((e) {
            final rank = e.key + 1;
            final m = e.value;
            return Container(
              margin: const EdgeInsets.only(bottom: 3),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: rank <= 3 ? AppTheme.accentGold.withValues(alpha: 0.05) : AppTheme.cardBg,
                border: Border.all(color: AppTheme.cardBorder),
              ),
              child: Row(children: [
                Text('#$rank', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold,
                    color: rank == 1 ? AppTheme.accentGold : AppTheme.textMuted)),
                const SizedBox(width: 8),
                Expanded(child: Text(m.name, style: const TextStyle(fontSize: 12, color: AppTheme.textLight))),
                Text(AppLocalizations.of(context).guildDmg(m.weeklyDamage), style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
              ]),
            );
          }),
        ],
      ),
    );
  }

  Future<void> _startBossFight(GameState game, GuildBoss boss) async {
    _bossAttacksToday++;
    setState(() => _inBossFight = true);

    final damage = await Navigator.push<int>(
      context,
      MaterialPageRoute(builder: (_) => _GuildBossBattle(
        game: game,
        boss: boss,
      )),
    );

    _inBossFight = false;
    if (damage != null && damage > 0) {
      _bossFightDamage = damage;
      _applyBossDamage(game, damage);
    }
    if (mounted) setState(() {});
  }

  void _applyBossDamage(GameState game, int damage) {
    game.addGuildBossDamage(damage); // persist weekly total for the ranked reward
    final coins = (damage ~/ 100).clamp(1, 50);
    if (game.guildId != null && game.guildId!.startsWith('dev_guild_') && _guild != null) {
      _guild!.weeklyBoss?.takeDamage(damage);
      final idx = _guild!.members.indexWhere((m) => m.userId == 'local_player');
      if (idx >= 0) {
        final old = _guild!.members[idx];
        _guild!.members[idx] = GuildMember(
          userId: old.userId, name: old.name, heroClass: old.heroClass,
          level: old.level, role: old.role,
          weeklyDamage: old.weeklyDamage + damage,
          totalDonated: old.totalDonated,
          guildCoins: old.guildCoins + coins,
          lastActive: DateTime.now(),
        );
      }
      final rng = Random();
      for (int i = 0; i < _guild!.members.length; i++) {
        if (_guild!.members[i].userId == 'local_player') continue;
        if (rng.nextInt(3) == 0) {
          final botDmg = (_guild!.members[i].level * 5 + rng.nextInt(50)) * 10;
          _guild!.weeklyBoss?.takeDamage(botDmg);
          final m = _guild!.members[i];
          _guild!.members[i] = GuildMember(
            userId: m.userId, name: m.name, heroClass: m.heroClass,
            level: m.level, role: m.role,
            weeklyDamage: m.weeklyDamage + botDmg,
            totalDonated: m.totalDonated, guildCoins: m.guildCoins,
            lastActive: m.lastActive,
          );
        }
      }
      game.guildCoins += coins;
      game.saveToLocal();
    }
  }

  Future<void> _attackBoss(GameState game) async {
    if (game.guildId == null || _guild == null) return;
    final damage = (game.hero.baseDmg + game.hero.level) * 10;
    final coins = (damage ~/ 100).clamp(1, 50);

    if (game.guildId!.startsWith('dev_guild_')) {
      // Dev guild — handle locally
      _guild!.weeklyBoss?.takeDamage(damage);
      // Update local member stats
      final idx = _guild!.members.indexWhere((m) => m.userId == 'local_player');
      if (idx >= 0) {
        final old = _guild!.members[idx];
        _guild!.members[idx] = GuildMember(
          userId: old.userId, name: old.name, heroClass: old.heroClass,
          level: old.level, role: old.role,
          weeklyDamage: old.weeklyDamage + damage,
          totalDonated: old.totalDonated,
          guildCoins: old.guildCoins + coins,
          lastActive: DateTime.now(),
        );
      }
      // Simulate other members also attacking
      final rng = Random();
      for (int i = 0; i < _guild!.members.length; i++) {
        if (_guild!.members[i].userId == 'local_player') continue;
        if (rng.nextInt(3) == 0) { // 33% chance each member also attacks
          final botDmg = (_guild!.members[i].level * 5 + rng.nextInt(50)) * 10;
          _guild!.weeklyBoss?.takeDamage(botDmg);
          final m = _guild!.members[i];
          _guild!.members[i] = GuildMember(
            userId: m.userId, name: m.name, heroClass: m.heroClass,
            level: m.level, role: m.role,
            weeklyDamage: m.weeklyDamage + botDmg,
            totalDonated: m.totalDonated, guildCoins: m.guildCoins,
            lastActive: m.lastActive,
          );
        }
      }
      game.guildCoins += coins;
      game.saveToLocal();
      if (mounted) setState(() {});
      return;
    }

    try {
      final user = _authService.currentUser;
      if (user == null) return;
      await _guildService.dealBossDamage(game.guildId!, user.uid, damage);
      game.guildCoins += coins;
      game.saveToLocal();
      _guild = await _guildService.fetchGuild(game.guildId!);
      if (mounted) setState(() {});
    } catch (_) {}
  }

  // ── Chat Tab ───────────────────────────────────────────────────────────────

  Widget _buildChatTab(GameState game, Guild guild) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(10),
            reverse: true,
            children: guild.messages.reversed.map((m) => Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: m.isSystem ? const Color(0xFF1a2a1a) : AppTheme.cardBg,
                border: Border(left: BorderSide(
                    color: m.isSystem ? const Color(0xFF44cc88) : AppTheme.accentGold, width: 2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Text(m.senderName, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold,
                        color: m.isSystem ? const Color(0xFF44cc88) : AppTheme.accentGold)),
                    const Spacer(),
                    Text(_timeAgo(m.timestamp),
                        style: const TextStyle(fontSize: 9, color: AppTheme.textMuted)),
                  ]),
                  const SizedBox(height: 2),
                  Text(m.text, style: const TextStyle(fontSize: 12, color: AppTheme.textLight, height: 1.4)),
                ],
              ),
            )).toList(),
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(10, 6, 10, 10),
          color: AppTheme.cardBg,
          child: Row(children: [
            Expanded(
              child: TextField(
                controller: _chatCtrl,
                maxLength: 100,
                style: const TextStyle(fontSize: 12, color: AppTheme.textLight),
                decoration: const InputDecoration(
                  counterText: '',
                  hintText: 'Type a message...',
                  hintStyle: TextStyle(color: AppTheme.textMuted),
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.send, color: AppTheme.accentGold, size: 20),
              onPressed: () => _sendMessage(game),
            ),
          ]),
        ),
      ],
    );
  }

  Future<void> _sendMessage(GameState game) async {
    final text = _chatCtrl.text.trim();
    // Only require a loaded guild + non-empty text. The old guard also required
    // game.guildId != null, which silently blocked sending whenever guildId
    // wasn't set even though the player was clearly viewing a guild.
    if (text.isEmpty || _guild == null) return;
    final msg = GuildMessage(
      senderId: 'local_player',
      senderName: game.hero.name,
      text: text,
      timestamp: DateTime.now(),
    );
    // Show the message immediately (optimistic display in _guild.messages),
    // then try to sync to the backend if this is a real networked guild.
    _guild!.messages.add(msg);
    _chatCtrl.clear();
    if (mounted) setState(() {});
    final gid = game.guildId;
    if (gid == null || gid.startsWith('dev_guild_')) return;
    try {
      await _guildService.sendMessage(gid, msg);
      final fresh = await _guildService.fetchGuild(gid);
      // Only adopt the server copy if it already includes our message, so the
      // optimistic one never disappears due to eventual consistency.
      if (fresh != null && mounted &&
          fresh.messages.any((m) => m.timestamp == msg.timestamp && m.text == msg.text)) {
        setState(() => _guild = fresh);
      }
    } catch (_) {
      // Keep the optimistic message even if the backend sync fails.
    }
  }

  String _timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return 'now';
    if (diff.inHours < 1) return '${diff.inMinutes}m';
    if (diff.inDays < 1) return '${diff.inHours}h';
    return '${diff.inDays}d';
  }

  // ── Shop Tab ───────────────────────────────────────────────────────────────

  // ── Guild War (Weekly GvG) tab ───────────────────────────────────────────
  Widget _buildWarTab(BuildContext context, GameState game, Guild guild) {
    game.syncGuildWar();
    const gold = AppTheme.accentGold;
    final phase = GuildWarSchedule.currentPhase();
    final war = game.guildWar;
    final enlisted = war != null;

    Widget phaseBanner() => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF0d1020),
        border: Border.all(color: gold.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(GuildWarSchedule.phaseLabel,
          style: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold)),
    );

    Widget scoreRow(String name, int score, Color c, bool me) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(children: [
        Icon(me ? Icons.person : Icons.groups, size: 16, color: c),
        const SizedBox(width: 6),
        Expanded(child: Text(name, style: TextStyle(fontSize: 13, color: c, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
        Text('$score', style: TextStyle(fontSize: 14, color: c, fontWeight: FontWeight.bold)),
      ]),
    );

    Widget standings() {
      final board = game.guildWarLeaderboard(guild.name);
      final rows = <Widget>[];
      for (var i = 0; i < board.length && i < 10; i++) {
        final e = board[i];
        final rankColor = i == 0 ? gold : i == 1 ? const Color(0xFFc0c0c0) : i == 2 ? const Color(0xFFcd7f32) : AppTheme.textMuted;
        rows.add(Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          margin: const EdgeInsets.only(bottom: 3),
          decoration: BoxDecoration(
            color: e.isPlayer ? gold.withValues(alpha: 0.12) : Colors.transparent,
            border: e.isPlayer ? Border.all(color: gold.withValues(alpha: 0.5)) : null,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(children: [
            SizedBox(width: 24, child: Text('#${i + 1}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: rankColor))),
            const SizedBox(width: 6),
            Expanded(child: Text(e.name, style: TextStyle(fontSize: 13, color: e.isPlayer ? gold : Colors.white, fontWeight: e.isPlayer ? FontWeight.bold : FontWeight.normal), overflow: TextOverflow.ellipsis)),
            Text('${e.wins}', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: e.isPlayer ? gold : Colors.white70)),
            const SizedBox(width: 3),
            const Text('W', style: TextStyle(fontSize: 10, color: AppTheme.textMuted)),
          ]),
        ));
      }
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF0d1020),
          border: Border.all(color: gold.withValues(alpha: 0.3)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const GameIcon(GameIconType.trophy, size: 15, color: gold),
            const SizedBox(width: 6),
            Text(AppLocalizations.of(context).guildWarStandings, style: AppTheme.pixelHeading(fontSize: 12, color: gold)),
            const Spacer(),
            Text(AppLocalizations.of(context).guildWarRecord(game.guildWarWins, game.guildWarLosses),
                style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
          ]),
          const SizedBox(height: 8),
          ...rows,
        ]),
      );
    }

    final banner = ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset('assets/guild_war_sign_up.webp',
          width: double.infinity, height: 150, fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
          errorBuilder: (_, __, ___) => const SizedBox.shrink()),
    );

    final children = <Widget>[banner, const SizedBox(height: 10), phaseBanner(), const SizedBox(height: 12)];

    if (!enlisted) {
      children.add(Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          border: Border.all(color: AppTheme.cardBorder),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(AppLocalizations.of(context).guildWeeklyWar, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 6),
          Text(AppLocalizations.of(context).guildWarBlurb,
              style: TextStyle(fontSize: 12, color: AppTheme.textMuted, height: 1.4)),
          const SizedBox(height: 12),
          SizedBox(width: double.infinity, child: ElevatedButton(
            onPressed: phase != GuildWarPhase.ended
                ? () {
                    if (game.enlistInGuildWar(guild.id, guild.name)) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(phase == GuildWarPhase.battle
                            ? AppLocalizations.of(context).guildEnlistedBattle
                            : AppLocalizations.of(context).guildEnlistedPrep),
                        duration: const Duration(seconds: 2)));
                    }
                  }
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: gold.withValues(alpha: 0.18), foregroundColor: gold,
              side: BorderSide(color: phase != GuildWarPhase.ended ? gold : AppTheme.cardBorder)),
            child: Text(phase != GuildWarPhase.ended ? AppLocalizations.of(context).guildEnlist : AppLocalizations.of(context).guildWarEndedWait,
                style: AppTheme.pixelHeading(fontSize: 12, color: phase != GuildWarPhase.ended ? gold : AppTheme.textMuted)),
          )),
        ]),
      ));
      children.add(const SizedBox(height: 16));
      children.add(standings());
      return ListView(padding: const EdgeInsets.all(14), children: children);
    }

    // Enlisted — show matchup + scores + phase action.
    final myScore = game.guildWarMyScore;
    final rivalScore = game.guildWarRivalScore;
    children.add(Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF241a2e), Color(0xFF17140F)]),
        border: Border.all(color: gold.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(children: [
        scoreRow(AppLocalizations.of(context).guildScoreYou(war.guildAName), myScore, gold, true),
        const Divider(color: Colors.white12, height: 10),
        scoreRow(war.guildBName, rivalScore, const Color(0xFFff6688), false),
        const SizedBox(height: 6),
        Text(myScore >= rivalScore ? AppLocalizations.of(context).guildLeads : AppLocalizations.of(context).guildBehind,
            style: TextStyle(fontSize: 11, color: myScore >= rivalScore ? const Color(0xFF66dd88) : const Color(0xFFffaa44))),
      ]),
    ));
    children.add(const SizedBox(height: 12));

    if (phase == GuildWarPhase.battle) {
      final charges = game.warAttacksRemaining;
      children.add(SizedBox(width: double.infinity, child: ElevatedButton(
        onPressed: charges > 0
            ? () { game.startGuildWarBattle(); if (game.warBattleMode) context.push(Routes.battle); }
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: gold.withValues(alpha: 0.18), foregroundColor: gold,
          padding: const EdgeInsets.symmetric(vertical: 12),
          side: BorderSide(color: charges > 0 ? gold : AppTheme.cardBorder)),
        child: Text(charges > 0 ? AppLocalizations.of(context).guildFightForGuild(charges, GameState.kWarAttacksPerDay) : AppLocalizations.of(context).guildNoWarAttacks,
            style: AppTheme.pixelHeading(fontSize: 12, color: charges > 0 ? gold : AppTheme.textMuted)),
      )));
      children.add(const SizedBox(height: 6));
      children.add(Text(AppLocalizations.of(context).guildWarRefresh,
          style: TextStyle(fontSize: 10, color: AppTheme.textMuted)));
    } else if (phase == GuildWarPhase.ended) {
      children.add(SizedBox(width: double.infinity, child: ElevatedButton(
        onPressed: game.warRewardsClaimed ? null : () {
          final r = game.claimGuildWarRewards();
          if (r != null && context.mounted) {
            final won = (r['won'] ?? 0) == 1;
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(AppLocalizations.of(context).guildWarRewardMsg(won ? AppLocalizations.of(context).guildWarVictory : AppLocalizations.of(context).guildWarOver, r['guildCoins'] ?? 0, r['gold'] ?? 0)),
              duration: const Duration(seconds: 3)));
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFcc8844).withValues(alpha: 0.18), foregroundColor: const Color(0xFFffaa44),
          padding: const EdgeInsets.symmetric(vertical: 12),
          side: BorderSide(color: game.warRewardsClaimed ? AppTheme.cardBorder : const Color(0xFFcc8844))),
        child: Text(game.warRewardsClaimed ? AppLocalizations.of(context).guildRewardsClaimed : AppLocalizations.of(context).guildClaimWarRewards,
            style: AppTheme.pixelHeading(fontSize: 12, color: game.warRewardsClaimed ? AppTheme.textMuted : const Color(0xFFffaa44))),
      )));
    } else {
      children.add(Text(AppLocalizations.of(context).guildWarBattleSoon,
          style: TextStyle(fontSize: 12, color: AppTheme.textMuted)));
    }

    children.add(const SizedBox(height: 16));
    children.add(standings());
    return ListView(padding: const EdgeInsets.all(14), children: children);
  }

  // Maps a guild-shop item to the new currency art (CurrencyIcon); non-currency
  // items (e.g. Arcane Dust) keep their emoji.
  Widget _guildShopItemIcon(GuildShopItem item, double size) {
    final cur = switch (item.id) {
      'guild_xp_scroll'     => 'xp',
      'guild_gold_bag'      => 'gold',
      'guild_shard_box'     => 'shards',
      'guild_echo_crystal'  => 'echoes',
      'guild_mythril_ore'   => 'mythril',
      'guild_essence_vial'  => 'shards',
      'guild_crystal_chest' => 'zcoins',
      _                     => null,
    };
    if (cur != null) return CurrencyIcon(id: cur, size: size);
    return Text(item.icon, style: TextStyle(fontSize: size));
  }

  Widget _buildShopTab(GameState game) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF0d1020),
              border: Border.all(color: AppTheme.accentGold.withValues(alpha: 0.3)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(children: [
              const Text('🪙', style: TextStyle(fontSize: 18)),
              const SizedBox(width: 8),
              Text('${game.guildCoins}',
                  style: GoogleFonts.rajdhani(fontSize: 17, fontWeight: FontWeight.bold, color: AppTheme.accentGold)),
              const SizedBox(width: 6),
              Text(AppLocalizations.of(context).guildCoinsLabel, style: TextStyle(fontSize: 12, color: AppTheme.textMuted)),
            ]),
          ),
          const SizedBox(height: 14),
          ...GuildShopItem.catalog.map((item) {
            final canAfford = game.guildCoins >= item.cost;
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: canAfford ? AppTheme.accentGold.withValues(alpha: 0.05) : AppTheme.cardBg,
                border: Border.all(color: canAfford ? AppTheme.accentGold.withValues(alpha: 0.5) : AppTheme.cardBorder),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(children: [
                _guildShopItemIcon(item, 24),
                const SizedBox(width: 12),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.name, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold,
                        color: canAfford ? AppTheme.textLight : AppTheme.textMuted)),
                    Text(item.description, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
                  ],
                )),
                GestureDetector(
                  onTap: canAfford ? () => _buyGuildItem(game, item) : null,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: canAfford ? AppTheme.accentGold.withValues(alpha: 0.12) : Colors.transparent,
                      border: Border.all(color: canAfford ? AppTheme.accentGold : AppTheme.cardBorder),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text('🪙${item.cost}', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold,
                        color: canAfford ? AppTheme.accentGold : AppTheme.textMuted)),
                  ),
                ),
              ]),
            );
          }),
        ],
      ),
    );
  }

  void _buyGuildItem(GameState game, GuildShopItem item) {
    if (game.guildCoins < item.cost) return;
    game.guildCoins -= item.cost;
    switch (item.id) {
      case 'guild_gold_bag':      game.gold     += 5000;
      case 'guild_shard_box':     game.shards   += 50;
      case 'guild_echo_crystal':  game.echoes   += 30;
      case 'guild_mythril_ore':   game.mythril  += 10;
      case 'guild_gem_dust':      game.gemShards += 25;
      case 'guild_essence_vial':  game.essence  += 100;
      case 'guild_crystal_chest': game.zcoins += 20;
      case 'guild_xp_scroll':    game.hero.gainExperience(game.hero.experienceToNextLevel ~/ 2);
      default: break;
    }
    game.saveToLocal();
    setState(() {});
  }
}

// ── Helper Widgets ───────────────────────────────────────────────────────────

class _GuildListTile extends StatelessWidget {
  const _GuildListTile({required this.guild, required this.onJoin});
  final Guild guild;
  final VoidCallback onJoin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        border: Border.all(color: AppTheme.cardBorder),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(children: [
        Text(guild.icon, style: const TextStyle(fontSize: 24)),
        const SizedBox(width: 10),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(guild.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.textLight)),
            Text(AppLocalizations.of(context).guildListLine(guild.level, guild.memberCount, guild.maxMembers),
                style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
          ],
        )),
        if (!guild.isFull)
          GestureDetector(
            onTap: onJoin,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.accentGold.withValues(alpha: 0.12),
                border: Border.all(color: AppTheme.accentGold),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(AppLocalizations.of(context).guildJoin, style: AppTheme.pixelHeading(fontSize: 11, color: AppTheme.accentGold)),
            ),
          )
        else
          Text(AppLocalizations.of(context).guildFull, style: TextStyle(fontSize: 10, color: AppTheme.textMuted)),
      ]),
    );
  }
}

class _BonusChip extends StatelessWidget {
  const _BonusChip(this.icon, this.label);
  final String icon, label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(icon, style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 9, color: AppTheme.textMuted)),
      ],
    );
  }
}

// ── Guild Boss Battle Screen ─────────────────────────────────────────────────

class _GuildBossBattle extends StatefulWidget {
  const _GuildBossBattle({required this.game, required this.boss});
  final GameState game;
  final GuildBoss boss;

  @override
  State<_GuildBossBattle> createState() => _GuildBossBattleState();
}

class _GuildBossBattleState extends State<_GuildBossBattle> {
  final _arenaKey  = GlobalKey<BattleArenaState>();
  final _effectKey = GlobalKey<ArenaAbilityEffectState>();
  late int _heroHp, _heroMaxHp, _bossHp, _bossMaxHp;
  int _totalDamage = 0;
  int _minHp       = 1 << 30; // lowest HP reached (telemetry)
  int _totalTaken  = 0;       // total damage taken (telemetry)
  bool _fighting = true;
  bool _won = false;
  final _rng = Random();
  final List<String> _log = [];

  // Cached hero combat stats — unified with the campaign / other arena modes.
  late int _heroDmgMod, _heroAc, _heroWeaponBase, _bossAtk;
  late DamageType _heroDmgType;
  double _heroDmgAllPct = 0, _heroPrestigeMult = 1.0;
  int _heroCritChancePct = 0, _heroCritDmgMult = 2;

  // Ability state (same as the other arena modes)
  int _gAbilityRound = 0;
  final Map<String, int> _gCooldownUntil = {};
  // Shared cross-mode combat status; the old per-screen fields proxy onto it so
  // the attack maths is unchanged while ability resolution routes through ModeCombat.
  final _st = ModeStatus();
  int  get _tempAtkBonus => _st.tempAtkPct;
  set  _tempAtkBonus(int v) => _st.tempAtkPct = v;
  int  get _tempAtkRounds => _st.tempAtkRounds;
  set  _tempAtkRounds(int v) => _st.tempAtkRounds = v;
  int  get _tempAcBonus => _st.tempAcPct;
  set  _tempAcBonus(int v) => _st.tempAcPct = v;
  int  get _tempAcRounds => _st.tempAcRounds;
  set  _tempAcRounds(int v) => _st.tempAcRounds = v;
  bool get _enemyStunned => _st.enemyStunnedThisRound;
  set  _enemyStunned(bool v) => _st.enemyStunnedThisRound = v;
  CcTracker get _cc => _st.cc;
  int  get _enemyWeakenRem => _st.enemyWeakenRounds;
  set  _enemyWeakenRem(int v) => _st.enemyWeakenRounds = v;
  int  get _enemyVulnRem => _st.enemyVulnRounds;
  set  _enemyVulnRem(int v) => _st.enemyVulnRounds = v;

  @override
  void initState() {
    super.initState();
    final game = widget.game;
    final hero = game.hero;
    _heroHp = hero.currentHealth;
    _heroMaxHp = hero.maxHealth;
    _bossHp = widget.boss.hp.clamp(1, widget.boss.maxHp);
    _bossMaxHp = widget.boss.maxHp;
    // Same relative threat scaling as every other mode: the boss hits for a
    // fraction of the hero's max HP so a member survives ~8-12 rounds before
    // being wiped (their damage dealt = their contribution to the weekly race).
    _bossAtk = game.enemyAtkFloorFor(true).clamp(10, 1 << 40);

    _heroDmgMod     = game.heroFlatDmgBonus;
    _heroWeaponBase = game.inventory.equippedWeaponDamage;
    // Full hero armor RATING (same source as the campaign, incl. STR/sets/gems/
    // artifacts/auras/mastery and the merc + subclass % boosts).
    _heroAc = game.heroArmorValue;
    _heroDmgType      = hero.activeDamageType;
    _heroDmgAllPct    = game.heroAllDamagePctFor(_heroDmgType);
    _heroPrestigeMult = game.prestigeDamageMult; // tier + Paragon damage (1.0 when none)
    _heroCritChancePct = game.totalCritChancePct;
    _heroCritDmgMult   = game.totalCritDamageMult.round();

    _log.add('⚔ ${hero.name} challenges ${widget.boss.name}!');
    game.audioService.startBattleMusic();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startFight());
  }

  @override
  void dispose() {
    widget.game.audioService.endBattleMusic();
    super.dispose();
  }

  Future<void> _startFight() async {
    if (!mounted) return;
    _cc.reset();
    final game = widget.game;
    await Future.delayed(const Duration(milliseconds: 500));

    while (mounted && _fighting && _heroHp > 0 && _bossHp > 0) {
      _gAbilityRound++;

      // ── Enemy damage-over-time tick (Fire/Poison/DoT abilities) ────────
      final dotTick = _st.tickDot();
      if (dotTick > 0) {
        _bossHp = (_bossHp - dotTick).clamp(0, _bossMaxHp);
        _totalDamage += dotTick;
        _log.add('✸ Ongoing damage: $dotTick.');
        _arenaKey.currentState?.addExtraFloat(dotTick);
        if (_bossHp <= 0) { await _bossDefeated(game); break; }
      }

      // ── Fire ready abilities (banner + effect overlay + sound) ────────
      for (final ability in game.unlockedAbilities) {
        final readyAt = _gCooldownUntil[ability.id] ?? 0;
        if (_gAbilityRound >= readyAt) {
          _applyAbilityEffect(game, ability);
          _gCooldownUntil[ability.id] =
              _gAbilityRound + game.scaledAbilityCooldown(ability);
          if (_bossHp <= 0) break;
        }
      }
      if (_bossHp <= 0) { await _bossDefeated(game); break; }

      // ── Hero attacks (temp ATK buff → % damage; vulnerable → +25% damage) ─
      final critPct = _heroCritChancePct;
      final crit = _rng.nextInt(100) < critPct;
      final die = _heroWeaponBase > 0
          ? _heroWeaponBase + _rng.nextInt((_heroWeaponBase ~/ 3).clamp(1, 50))
          : _rng.nextInt(8) + 1;
      var dmg = ((crit ? die * _heroCritDmgMult : die) + _heroDmgMod).clamp(1, 1000000000000000);
      dmg = (dmg * (1 + _heroDmgAllPct / 100) * _heroPrestigeMult).round();
      // attackBonus ability is now a % damage buff (matches the campaign).
      if (_tempAtkBonus > 0) dmg = (dmg * (1 + _tempAtkBonus / 100.0)).round();
      if (_enemyVulnRem > 0) dmg = (dmg * 1.25).round();
      dmg = dmg.clamp(1, 1000000000000000);
      _bossHp = (_bossHp - dmg).clamp(0, _bossMaxHp);
      _totalDamage += dmg;
      setState(() => _log.add('${crit ? 'CRIT! ' : 'Hit! '}$dmg dmg (Boss: $_bossHp/$_bossMaxHp)'));
      game.audioService.playHitWithType(_heroDmgType);
      _arenaKey.currentState?.playHeroAttack(dmg,
          isCrit: crit, heroClass: game.hero.heroClass, damageType: _heroDmgType);
      final ls = game.lifestealHealPerHit();
      if (ls > 0 && _heroHp < _heroMaxHp) {
        _heroHp = (_heroHp + ls).clamp(0, _heroMaxHp);
        _log.add('🩸 Lifesteal: +$ls HP.');
      }

      if (_bossHp <= 0) { await _bossDefeated(game); break; }

      await Future.delayed(Duration(milliseconds: game.scaledInterval(1200)));
      if (!mounted || !_fighting) break;

      // ── Boss attacks (stun skips; dodge negates; weaken -30% atk; armor =
      //    rating DR). Guild bosses are untyped, so incoming is physical. ──
      _cc.tickRound();
      if (_enemyStunned) {
        _enemyStunned = false;
        setState(() => _log.add('${widget.boss.name} is stunned — skips attack!'));
      } else if (game.effectiveDodgePct > 0 && _rng.nextDouble() * 100 < game.effectiveDodgePct) {
        setState(() => _log.add('You evade ${widget.boss.name}\'s attack! (dodge)'));
      } else {
        final atk = _enemyWeakenRem > 0 ? max(1, (_bossAtk * 0.7).round()) : _bossAtk;
        final raw = _rng.nextInt(atk > 0 ? atk : 1) + 1;
        final bossDmg = GameState.physicalAfterArmor(raw, _heroAc, tempAcPct: _tempAcBonus)
            .clamp(1, 1000000000000000);
        final through = _st.absorb(bossDmg); // barrier soaks first (absorbShield)
        if (through < bossDmg) _log.add('🛡 Barrier absorbs ${bossDmg - through}.');
        _heroHp = (_heroHp - through).clamp(0, _heroMaxHp);
        _totalTaken += through;
        if (_heroHp < _minHp) _minHp = _heroHp;
        setState(() => _log.add('${widget.boss.name} hits $through dmg (You: $_heroHp/$_heroMaxHp)'));
        game.audioService.playEnemyAttack(weaknessForEnemyId(widget.boss.spriteId));
        _arenaKey.currentState?.playEnemyAttack(through);
        final thorn = ModeCombat.thornsReflect(game, bossDmg);
        if (thorn > 0) {
          _bossHp = (_bossHp - thorn).clamp(0, _bossMaxHp);
          _totalDamage += thorn;
          _log.add('🌵 Thorns reflect $thorn dmg!');
        }
      }

      if (_heroHp <= 0) {
        _log.add('💀 You have fallen! Total damage dealt: $_totalDamage');
        await (_arenaKey.currentState?.playHeroDeath() ?? Future.value());
        await Future.delayed(const Duration(seconds: 3));
        if (mounted) setState(() { _fighting = false; });
        break;
      }

      // ── Tick buff/debuff durations at end of round ────────────────────
      if (_tempAtkRounds > 0) { _tempAtkRounds--; if (_tempAtkRounds == 0) _tempAtkBonus = 0; }
      if (_tempAcRounds  > 0) { _tempAcRounds--;  if (_tempAcRounds  == 0) _tempAcBonus  = 0; }
      if (_enemyWeakenRem > 0) _enemyWeakenRem--;
      if (_enemyVulnRem   > 0) _enemyVulnRem--;

      await Future.delayed(Duration(milliseconds: game.scaledInterval(1200)));
    }

    final minHp = _minHp == (1 << 30) ? _heroMaxHp : _minHp;
    ModeCombat.logBalance({
      'mode': 'guild', 'tier': 0, 'win': _won,
      'rounds': _gAbilityRound, 'h_lvl': game.hero.level,
      'h_hp': _heroMaxHp, 'h_hp_end': _heroHp.clamp(0, _heroMaxHp),
      'h_hp_pct': _heroMaxHp > 0 ? (_heroHp.clamp(0, _heroMaxHp) * 100 / _heroMaxHp).round() : 0,
      'h_hp_min_pct': _heroMaxHp > 0 ? (minHp.clamp(0, _heroMaxHp) * 100 / _heroMaxHp).round() : 100,
      'h_dmg_taken': _totalTaken, 'e_name': widget.boss.name,
      'e_hp': _bossMaxHp, 'dmg': _totalDamage,
    });
  }

  Future<void> _bossDefeated(GameState game) async {
    final coins = (_totalDamage ~/ 50).clamp(5, 100);
    const crystalReward = 10;
    game.guildCoins += coins;
    game.zcoins += crystalReward;
    game.rollRuneDrop();
    game.saveToLocal();
    setState(() => _log.add('✦ BOSS DEFEATED! Total damage: $_totalDamage'));
    _log.add('🪙 +$coins Guild Coins  🪙 +$crystalReward ZCoins');
    _arenaKey.currentState?.playEnemyDeath();
    await Future.delayed(const Duration(milliseconds: 900));
    if (mounted) setState(() { _won = true; _fighting = false; });
  }

  void _applyAbilityEffect(GameState game, HeroAbility ability) {
    _arenaKey.currentState?.playAbilityBanner(ability.name, ability.effect, id: ability.id);
    _effectKey.currentState?.playEffect(ability.id);
    game.audioService.playAbilityFull(ability.effect, _heroDmgType);
    final sv = game.scaledAbilityValue(ability);
    ModeCombat.applyAbility(
      game, ability, sv, _st,
      dealDamage: (d) {
        _bossHp = (_bossHp - d).clamp(0, _bossMaxHp);
        _totalDamage += d;
        _arenaKey.currentState?.addExtraFloat(d);
      },
      healHero: (hp) {
        setState(() => _heroHp = (_heroHp + hp).clamp(0, _heroMaxHp));
        _arenaKey.currentState?.addExtraFloat(hp, isHeal: true);
      },
      log: _log.add,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A2623),
        title: Text(AppLocalizations.of(context).guildBossTitle, style: AppTheme.pixelHeading(fontSize: 14, letterSpacing: 2)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context, _totalDamage),
        ),
      ),
      body: Column(
        children: [
          // Full battle-arena animation (same as campaign / boss rush / dungeon)
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                BattleArena(
                  key: _arenaKey,
                  heroName:       widget.game.hero.name,
                  heroLevel:      widget.game.hero.level,
                  heroCurrentHp:  _heroHp,
                  heroMaxHp:      _heroMaxHp,
                  heroAttack:     widget.game.avgHeroHit,
                  heroSpriteId:   widget.game.heroBattleSpriteId,
                  heroGender:     widget.game.hero.gender,
                  heroRace:       widget.game.heroRace,
                  heroAuraColor:    widget.game.heroAuraColor,
                  heroAuraIntensity: widget.game.heroAuraIntensity,
                  heroColorFilter:  widget.game.heroSpriteFilter,
                  heroDamageType: _heroDmgType,
                  heroCritPct:    _heroCritChancePct,
                  heroArmor:      _heroAc,
                  heroBuffGlows: [
                    if (_tempAtkBonus > 0) const Color(0xFFffcc00),
                    if (_tempAcBonus  > 0) const Color(0xFF66aaff),
                  ],
                  enemyDebuffGlows: [
                    if (_enemyStunned)       const Color(0xFFcc44ff),
                    if (_enemyWeakenRem > 0) const Color(0xFFff4488),
                    if (_enemyVulnRem   > 0) const Color(0xFFff8800),
                  ],
                  enemyName:      widget.boss.name,
                  enemyLevel:     (widget.boss.maxHp ~/ 500).clamp(1, 99),
                  enemyCurrentHp: _bossHp,
                  enemyMaxHp:     _bossMaxHp,
                  enemyAttack:    _bossAtk,
                  enemyId:        widget.boss.spriteId,
                  isBoss:         true,
                ),
                ArenaAbilityEffect(key: _effectKey),
              ],
            ),
          ),
          if (_fighting)
            SafeArea(
              top: false,
              child: BattleIconBar(
                localCooldownResolver: (id) {
                  final ability = widget.game.unlockedAbilities
                      .firstWhere((a) => a.id == id);
                  final totalCd = widget.game.scaledAbilityCooldown(ability);
                  final readyAt = _gCooldownUntil[id] ?? 0;
                  return (readyAt - _gAbilityRound).clamp(0, totalCd);
                },
              ),
            ),
          // Result + back button. SafeArea(bottom) keeps RETURN TO GUILD clear of
          // the system navigation bar so it's always tappable.
          if (!_fighting)
            SafeArea(
              top: false,
              child: Container(
              padding: const EdgeInsets.all(14),
              color: _won ? const Color(0xFF0a2a0a) : const Color(0xFF2a0a0a),
              child: Column(children: [
                Text(_won ? AppLocalizations.of(context).guildBossWin : AppLocalizations.of(context).guildBossLose,
                    style: AppTheme.pixelHeading(fontSize: 16, letterSpacing: 2,
                        color: _won ? const Color(0xFF44cc88) : const Color(0xFFcc4444))),
                const SizedBox(height: 4),
                Text(AppLocalizations.of(context).guildTotalDamage(_totalDamage),
                    style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context, _totalDamage),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.accentGold.withValues(alpha: 0.15),
                      foregroundColor: AppTheme.accentGold,
                      side: const BorderSide(color: AppTheme.accentGold),
                    ),
                    child: Text(AppLocalizations.of(context).guildReturn,
                        style: AppTheme.pixelHeading(fontSize: 12, color: AppTheme.accentGold)),
                  ),
                ),
              ]),
            ),
            ),
        ],
      ),
    );
  }
}

// Contribution button — shows CP amount and its gold cost.
class _CpButton extends StatelessWidget {
  const _CpButton({
    required this.cp,
    required this.goldCost,
    required this.enabled,
    required this.onTap,
  });
  final int cp;
  final int goldCost;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: enabled ? AppTheme.accentGold.withValues(alpha: 0.12) : Colors.transparent,
          border: Border.all(color: enabled ? AppTheme.accentGold : AppTheme.cardBorder),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(AppLocalizations.of(context).guildCpAmount(cp),
                style: TextStyle(
                    fontSize: 13, fontWeight: FontWeight.bold,
                    color: enabled ? AppTheme.accentGold : AppTheme.textMuted)),
            const SizedBox(height: 2),
            Text(AppLocalizations.of(context).guildGoldCost(AppTheme.fmtNumber(goldCost)),
                style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
          ],
        ),
      ),
    );
  }
}
