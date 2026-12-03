import 'package:flutter/foundation.dart' show kDebugMode, kIsWeb;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/shop_catalog.dart';
import '../models/palette_skin.dart';
import '../demo_config.dart';
import '../services/ad_service.dart';
import '../services/game_state.dart';
import '../services/iap_service.dart';
import '../theme/app_theme.dart';
import '../widgets/battle_sprites.dart';
import '../widgets/currency_icon.dart';
import '../widgets/vip_emblem.dart';
import '../widgets/item_sprites.dart';
import '../widgets/zcoin_icon.dart';
import '../models/equipment.dart';
import 'aura_shop_screen.dart';
import '../l10n/app_localizations.dart';

// Set false before publishing to stores
const bool _kCheatsEnabled = false;

class PremiumShopScreen extends StatefulWidget {
  const PremiumShopScreen({super.key, this.initialTab = 0});

  /// Tab to open on: 0 Bundles · 1 VIP · 2 Starter · 3 Resources · 4 Cosmetics.
  final int initialTab;

  /// VIP tab index — where the Premium Pass / subscriptions live.
  static const int vipTab = 1;

  @override
  State<PremiumShopScreen> createState() => _PremiumShopScreenState();
}

class _PremiumShopScreenState extends State<PremiumShopScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs = TabController(
      length: 5, vsync: this, initialIndex: widget.initialTab.clamp(0, 4));

  static const _tabIcons  = ['💎', '⭐', '🎁', '💰', '🎨'];

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final game = GameStateProvider.of(context);

    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A2623),
        title: Text(AppLocalizations.of(context).navShop, style: AppTheme.pixelHeading(fontSize: 14, letterSpacing: 2)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const ZCoinIcon(size: 14),
              const SizedBox(width: 4),
              Text(AppTheme.fmtNumber(game.zcoins),
                  style: AppTheme.pixelHeading(fontSize: 13, color: const Color(0xFFffcc44))),
            ]),
          ),
        ],
        bottom: TabBar(
          controller: _tabs,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          labelStyle: AppTheme.pixelHeading(fontSize: 10, letterSpacing: 1),
          labelPadding: const EdgeInsets.symmetric(horizontal: 12),
          unselectedLabelColor: AppTheme.textMuted,
          indicatorColor: AppTheme.accentGold,
          tabs: List.generate(_tabIcons.length, (i) =>
            Tab(text: '${_tabIcons[i]} ${[
              AppLocalizations.of(context).shopTabBundles,
              AppLocalizations.of(context).shopTabVip,
              AppLocalizations.of(context).shopTabStarter,
              AppLocalizations.of(context).shopTabResources,
              AppLocalizations.of(context).shopTabCosmetics,
            ][i]}')),
        ),
      ),
      body: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(
          dragDevices: {
            PointerDeviceKind.mouse,
            PointerDeviceKind.touch,
            PointerDeviceKind.trackpad,
          },
        ),
        child: TabBarView(
        controller: _tabs,
        children: [
          // ── BUNDLES ──────────────────────────────────────────
          ListView(
            padding: const EdgeInsets.all(14),
            children: [
              _SectionLabel(AppLocalizations.of(context).shopSecBundles, AppLocalizations.of(context).shopSecBundlesSub),
              if (_kCheatsEnabled) _DebugGrantPanel(game: game),
              // Demo builds have no real ad network — the rewarded-ad path would
              // "succeed" instantly and hand out free ZCoins, so hide it.
              if (!kDemoBuild) _WatchAdCard(game: game),
              if (!kDemoBuild) const SizedBox(height: 8),
              for (int i = 0; i < IapService.packages.length; i++)
                _CrystalCard(
                  pkg: IapService.packages[i],
                  game: game,
                  // Anchor the biggest pack as the value pick.
                  featured: i == IapService.packages.length - 1,
                ),
              const SizedBox(height: 24),
            ],
          ),

          // ── VIP ───────────────────────────────────────────────
          ListView(
            padding: const EdgeInsets.all(14),
            children: [
              _SectionLabel(AppLocalizations.of(context).shopSecVip, AppLocalizations.of(context).shopSecVipSub),
              _LifetimeCard(game: game),
              ...SubscriptionTier.all.map((sub) => _SubCard(sub: sub, game: game)),
              const SizedBox(height: 16),
              if (IapService.platformSupported) ...[
                _RestorePurchasesButton(game: game),
                const SizedBox(height: 24),
              ],
            ],
          ),

          // ── STARTER PACKS ─────────────────────────────────────
          ListView(
            padding: const EdgeInsets.all(14),
            children: [
              _SectionLabel(AppLocalizations.of(context).shopSecStarter, AppLocalizations.of(context).shopSecStarterSub),
              ...StarterPack.all.map((pack) => _PackCard(
                    pack: pack,
                    game: game,
                    // Anchor the mid-tier hero pack as the popular pick.
                    featured: pack.productId == 'pack_hero',
                  )),
              const SizedBox(height: 24),
            ],
          ),

          // ── RESOURCES (spend ZCoins on resources) ─────────────
          ListView(
            padding: const EdgeInsets.all(14),
            children: [
              _SectionLabel(AppLocalizations.of(context).shopSecResources, AppLocalizations.of(context).shopSecResourcesSub),
              ...ResourceBundle.all.map((b) => _ResourceCard(bundle: b, game: game)),
              const SizedBox(height: 24),
            ],
          ),

          // ── COSMETICS (skins · auras · boosts · titles · frames · slots) ──
          ListView(
            padding: const EdgeInsets.all(14),
            children: [
              _PremiumSkinShowcase(game: game),
              const SizedBox(height: 18),
              CosmeticsSkinsSection(game: game, scrollable: false),
              const SizedBox(height: 22),
              _SectionLabel(AppLocalizations.of(context).shopSecAuras, AppLocalizations.of(context).shopSecAurasSub),
              CosmeticsAurasSection(game: game, scrollable: false),
              const SizedBox(height: 22),
              _SectionLabel(AppLocalizations.of(context).shopSecBoosts, AppLocalizations.of(context).shopSecBoostsSub),
              CosmeticsBoostsSection(game: game, scrollable: false),
              const SizedBox(height: 22),
              _SectionLabel(AppLocalizations.of(context).shopSecTitles, AppLocalizations.of(context).shopSecTitlesSub),
              ...CosmeticItem.all
                  .where((c) => c.type == CosmeticType.title)
                  .map((item) => _CosmeticCard(item: item, game: game)),
              const SizedBox(height: 20),
              _SectionLabel(AppLocalizations.of(context).shopSecColours, AppLocalizations.of(context).shopSecColoursSub),
              ...CosmeticItem.all
                  .where((c) => c.type == CosmeticType.nameColor)
                  .map((item) => _CosmeticCard(item: item, game: game)),
              const SizedBox(height: 20),
              _SectionLabel(AppLocalizations.of(context).shopSecFrames, AppLocalizations.of(context).shopSecFramesSub),
              ...CosmeticItem.all
                  .where((c) => c.type == CosmeticType.frame)
                  .map((item) => _CosmeticCard(item: item, game: game)),
              const SizedBox(height: 20),
              AttackEffectsSection(game: game, scrollable: false),
              const SizedBox(height: 22),
              _SectionLabel(AppLocalizations.of(context).shopSecSlots, AppLocalizations.of(context).shopSecSlotsSub),
              CosmeticsMiscSection(game: game, scrollable: false),
              const SizedBox(height: 24),
            ],
          ),
        ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.title, this.subtitle);
  final String title, subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTheme.pixelHeading(fontSize: 11, letterSpacing: 2, color: AppTheme.accentGold)),
          Text(subtitle, style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
        ],
      ),
    );
  }
}

/// Shared "premium tile" styling (gradient + accent glow border) so the shop's
/// money cards — bundles, starter packs, VIP, premium skin — read consistently.
BoxDecoration _premiumTile(Color accent, {bool active = false}) => BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          accent.withValues(alpha: 0.22),
          const Color(0xFF17140F),
          accent.withValues(alpha: 0.14),
        ],
      ),
      border: Border.all(
          color: active ? const Color(0xFF44cc88) : accent.withValues(alpha: 0.6),
          width: 1.5),
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(color: accent.withValues(alpha: 0.18), blurRadius: 14, spreadRadius: 1),
      ],
    );

/// A small anchor-badge pill ("BEST VALUE" / "MOST POPULAR").
class _ValueBadge extends StatelessWidget {
  const _ValueBadge(this.label, this.color);
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 8)],
        ),
        child: Text(label,
            style: const TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
                color: Color(0xFF1A1410))),
      );
}

// ─── Premium class-skin showcase (real-money $4.99 endgame armour) ───────────
class _PremiumSkinShowcase extends StatelessWidget {
  const _PremiumSkinShowcase({required this.game});
  final GameState game;

  @override
  Widget build(BuildContext context) {
    final def = premiumSkinForClass(game.hero.heroClass);
    if (def == null) return const SizedBox.shrink();

    final owned    = game.premiumSkinOwned(def.id);
    final equipped = game.equippedPremiumSkinId == def.id;
    final storePrice = game.storePriceFor(def.productId);
    final price = storePrice.isNotEmpty ? storePrice : def.fallbackPrice;
    final accent = def.accentColor;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            def.previewColor.withValues(alpha: 0.22),
            const Color(0xFF17140F),
            accent.withValues(alpha: 0.14),
          ],
        ),
        border: Border.all(color: accent.withValues(alpha: 0.6), width: 1.5),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(color: accent.withValues(alpha: 0.18), blurRadius: 14, spreadRadius: 1),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header ribbon
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [accent.withValues(alpha: 0.30), Colors.transparent],
              ),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(7)),
            ),
            child: Row(
              children: [
                const Text('👑', style: TextStyle(fontSize: 16)),
                const SizedBox(width: 8),
                Text(AppLocalizations.of(context).shopPremiumArmor,
                    style: AppTheme.pixelHeading(
                        fontSize: 11, letterSpacing: 2, color: accent)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 6, 14, 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Large sprite preview
                Container(
                  width: 88,
                  height: 116,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.28),
                    border: Border.all(color: accent.withValues(alpha: 0.45)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: StaticEnemySprite(spriteId: def.id, size: 96),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(def.name,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: accent)),
                      const SizedBox(height: 2),
                      Text(AppLocalizations.of(context).shopEndgameSkin(game.hero.heroClass.displayName),
                          style: const TextStyle(fontSize: 12, color: AppTheme.textMuted)),
                      const SizedBox(height: 8),
                      Text(def.description,
                          style: const TextStyle(
                              fontSize: 13, color: AppTheme.textLight, height: 1.35)),
                      const SizedBox(height: 12),
                      _buildAction(context, owned, equipped, price),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Bundled bonuses (all ZCoin-skin bonuses combined)
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.auto_awesome, size: 13, color: accent),
                    const SizedBox(width: 6),
                    Text(AppLocalizations.of(context).shopIncludedBonuses,
                        style: AppTheme.pixelHeading(
                            fontSize: 10, letterSpacing: 1.5, color: accent)),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(AppLocalizations.of(context).shopEverySkin,
                          style: const TextStyle(fontSize: 10, color: AppTheme.textMuted)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final label in premiumSkinBonusLabels())
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.12),
                          border: Border.all(color: accent.withValues(alpha: 0.4)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(label,
                            style: const TextStyle(
                                fontSize: 12, color: AppTheme.textLight)),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAction(BuildContext context, bool owned, bool equipped, String price) {
    final def = premiumSkinForClass(game.hero.heroClass)!;
    final accent = def.accentColor;

    if (equipped) {
      return Row(children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.18),
            border: Border.all(color: accent),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(AppLocalizations.of(context).shopEquippedCheck,
              style: AppTheme.pixelHeading(fontSize: 11, color: accent)),
        ),
        const SizedBox(width: 8),
        _PremiumButton(
          label: AppLocalizations.of(context).shopUnequip,
          filled: false,
          color: AppTheme.textMuted,
          onTap: () => game.equipPremiumSkin(null),
        ),
      ]);
    }
    if (owned) {
      return _PremiumButton(
        label: AppLocalizations.of(context).auraEquip,
        filled: true,
        color: accent,
        onTap: () => game.equipPremiumSkin(def.id),
      );
    }
    // Web routes to Stripe (price comes from the catalog, so storeReady is just
    // storeReady); Android requires the live Play price.
    final storeReady = game.storeReady &&
        (kIsWeb || game.iapService.priceFor(def.productId).isNotEmpty);
    return _PremiumButton(
      label: AppLocalizations.of(context).shopUnlockPrice(price),
      filled: true,
      color: const Color(0xFFffcc44),
      onTap: () {
        if (storeReady) {
          // Real purchase — fulfilled async (purchase stream / webhook credit).
          game.buyEntitlement(def.productId);
        } else if (_kCheatsEnabled) {
          // Store not configured yet (e.g. sideloaded test build): unlock now so
          // the skin can be tested. Disabled once _kCheatsEnabled is false.
          game.unlockPremiumSkin(def.id);
        }
      },
    );
  }
}

class _PremiumButton extends StatelessWidget {
  const _PremiumButton({
    required this.label,
    required this.filled,
    required this.color,
    required this.onTap,
  });
  final String label;
  final bool filled;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: filled ? color.withValues(alpha: 0.9) : Colors.transparent,
          border: Border.all(color: color, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(label,
            style: AppTheme.pixelHeading(
                fontSize: 12,
                letterSpacing: 1,
                color: filled ? const Color(0xFF17140F) : color)),
      ),
    );
  }
}

class _PackCard extends StatelessWidget {
  const _PackCard({required this.pack, required this.game, this.featured = false});
  final StarterPack pack;
  final GameState game;
  final bool featured;

  // The headline gear each pack grants, shown as the card's "picture" using the
  // REAL pixel-art gear sprite + rarity glow (same art as loot drops). Keyed off
  // the gear entry in the pack contents so it stays in sync with
  // GameState.purchaseStarterPack (epicHelmet/legendaryWeapon/setPiece).
  static ({ItemSlot slot, ItemRarity rarity, String label})? _signatureItem(StarterPack p) {
    if (p.contents.containsKey('epicHelmet')) {
      return (slot: ItemSlot.helmet, rarity: ItemRarity.epic, label: 'Epic');
    }
    if (p.contents.containsKey('legendaryWeapon')) {
      return (slot: ItemSlot.weapon, rarity: ItemRarity.legendary, label: 'Legendary');
    }
    if (p.contents.containsKey('setPiece')) {
      return (slot: ItemSlot.armor, rarity: ItemRarity.set, label: 'Set');
    }
    return null;
  }

  static bool _isGearKey(String k) =>
      k == 'epicHelmet' || k == 'legendaryWeapon' || k == 'setPiece';

  @override
  Widget build(BuildContext context) {
    final bought = game.purchasedPacks.contains(pack.id);
    final sig = _signatureItem(pack);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: _premiumTile(pack.color, active: bought),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (featured) ...[
            _ValueBadge('MOST POPULAR', pack.color),
            const SizedBox(height: 8),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Headline item showcase — the gear + rarity this pack grants,
              // framed in its rarity colour (mirrors the VIP emblem showcase).
              if (sig != null) ...[
                _itemPicture(sig),
                const SizedBox(width: 14),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(pack.name,
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: pack.color)),
                    const SizedBox(height: 2),
                    Text(pack.description,
                        style: const TextStyle(fontSize: 11, color: AppTheme.textMuted, height: 1.3)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 10,
                      runSpacing: 4,
                      children: pack.contents.entries
                          .where((e) => !_isGearKey(e.key))
                          .map((e) => CurrencyAmount(e.key, AppTheme.fmtNumber(e.value),
                              size: 13,
                              textStyle: TextStyle(
                                  fontSize: 11, color: pack.color, fontWeight: FontWeight.w600)))
                          .toList(),
                    ),
                    const SizedBox(height: 12),
                    if (bought)
                      Row(children: [
                        const Icon(Icons.check_circle, size: 16, color: Color(0xFF44cc88)),
                        const SizedBox(width: 6),
                        Text(AppLocalizations.of(context).armOwned,
                            style: const TextStyle(
                                fontSize: 12, color: Color(0xFF44cc88), fontWeight: FontWeight.bold)),
                      ])
                    else
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (pack.productId != null && game.storeReady) {
                              game.buyEntitlement(pack.productId!);
                            } else if (kDebugMode) {
                              game.purchaseStarterPack(pack.id);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text(AppLocalizations.of(context).shopStoreUnavailable),
                                backgroundColor: const Color(0xFF442222),
                                duration: const Duration(seconds: 2),
                              ));
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: pack.color.withValues(alpha: 0.2),
                            foregroundColor: pack.color,
                            side: BorderSide(color: pack.color),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                          ),
                          child: Builder(builder: (ctx) {
                            final storePrice = pack.productId != null
                                ? game.storePriceFor(pack.productId!)
                                : '';
                            return Text(storePrice.isNotEmpty ? storePrice : pack.price,
                                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold));
                          }),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _itemPicture(({ItemSlot slot, ItemRarity rarity, String label}) sig) {
    final color = ItemSprite.glowColorFor(sig.rarity) ?? Colors.white;
    return Container(
      width: 88,
      height: 108,
      decoration: BoxDecoration(
        gradient: RadialGradient(colors: [
          color.withValues(alpha: 0.22),
          Colors.black.withValues(alpha: 0.35),
        ]),
        border: Border.all(color: color.withValues(alpha: 0.6), width: 1.5),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [BoxShadow(color: color.withValues(alpha: 0.25), blurRadius: 10)],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Real pixel-art gear sprite (weapon / armor / helmet) with its rarity
          // glow — the same art shown for loot drops in the Inventory.
          ItemSprite(slot: sig.slot, rarity: sig.rarity, size: 58),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(sig.label.toUpperCase(),
                style: TextStyle(
                    fontSize: 9, fontWeight: FontWeight.bold, color: color, letterSpacing: 1)),
          ),
        ],
      ),
    );
  }

}

class _CrystalCard extends StatelessWidget {
  const _CrystalCard({required this.pkg, required this.game, this.featured = false});
  final CrystalPackage pkg;
  final GameState game;
  final bool featured;

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFFffcc44);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: _premiumTile(accent),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (featured) ...[
            const _ValueBadge('BEST VALUE', accent),
            const SizedBox(height: 8),
          ],
          Row(children: [
        const ZCoinIcon(size: 20),
        const SizedBox(width: 10),
        Expanded(child: Text(pkg.label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFFffcc44)))),
        ElevatedButton(
          onPressed: () async {
            if (kIsWeb) {
              // Web → Stripe Checkout (opens the hosted checkout; ZCoins are
              // credited back via the webhook → pendingZCoins listener).
              final res = await game.purchaseSku(pkg.productId);
              if (!res.ok && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(res.message ?? 'Could not start checkout.'),
                  backgroundColor: const Color(0xFF442222),
                  duration: const Duration(seconds: 2),
                ));
              }
            } else if (game.iapService.storeAvailable) {
              game.iapService.buyConsumable(pkg.productId);
            } else if (kDebugMode) {
              game.grantCrystals(pkg.zcoins);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(AppLocalizations.of(context).shopStoreUnavailable),
                backgroundColor: Color(0xFF442222),
                duration: Duration(seconds: 2),
              ));
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFcc88ff).withValues(alpha: 0.15),
            foregroundColor: const Color(0xFFcc88ff),
            side: const BorderSide(color: Color(0xFFcc88ff)),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          ),
          child: Builder(builder: (ctx) {
            final storePrice = kIsWeb
                ? (game.storeBilling?.displayPrice(pkg.productId) ?? '')
                : game.iapService.priceFor(pkg.productId);
            return Text(storePrice.isNotEmpty ? storePrice : pkg.fallbackPrice,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold));
          }),
        ),
      ]),
        ],
      ),
    );
  }
}

class _LifetimeCard extends StatelessWidget {
  const _LifetimeCard({required this.game});
  final GameState game;

  static const _productId = 'lifetime_premium';
  static const _fallbackPrice = '\$9.99';
  // Ruby red (was gold) so the lifetime "Eternal Pact" stands apart from the
  // gold-accented subscription VIP packs as the headline, forever tier.
  static const _accent = Color(0xFFD1434B); // ruby red

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final owned = game.lifetimePremium;
    final storePrice = game.iapService.priceFor(_productId);
    final displayPrice = storePrice.isNotEmpty ? storePrice : _fallbackPrice;
    const activeGreen = Color(0xFF44cc88);

    final perks = [
      l.shopLifetimePerk1,
      l.shopLifetimePerk2,
      l.shopLifetimePerk3,
      l.shopLifetimePerk4,
      l.shopLifetimePerk5,
      l.shopLifetimePerk6,
      l.shopLifetimePerk7,
      // (Dropped the old "Auto-Campaign (free from stage 5)" perk — auto-campaign
      // is now an always-on default feature, so it's no longer a premium perk.)
    ];

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _accent.withValues(alpha: 0.28),
            const Color(0xFF17140F),
            _accent.withValues(alpha: 0.18),
          ],
        ),
        border: Border.all(
          color: owned ? activeGreen : _accent.withValues(alpha: 0.75),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(color: _accent.withValues(alpha: 0.25), blurRadius: 18, spreadRadius: 2),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header ribbon
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [_accent.withValues(alpha: 0.35), Colors.transparent],
              ),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(7)),
            ),
            child: Row(children: [
              const Text('♾️', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Text(l.shopLifetimeTitle,
                  style: AppTheme.pixelHeading(fontSize: 13, letterSpacing: 2, color: _accent)),
              const SizedBox(width: 8),
              _ValueBadge(l.shopLifetimeBadge, _accent),
              const Spacer(),
              Text(owned ? '' : displayPrice,
                  style: AppTheme.pixelHeading(fontSize: 11, color: _accent)),
            ]),
          ),

          // Preview — a large crown emblem (radial glow + light rays) beside the
          // tagline + action, mirroring the premium-skin showcase so the
          // "forever" tier reads as the headline offer, not a plain text card.
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 92,
                  height: 118,
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: [
                        _accent.withValues(alpha: 0.22),
                        Colors.black.withValues(alpha: 0.32),
                      ],
                    ),
                    border: Border.all(color: _accent.withValues(alpha: 0.45)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: const VipEmblem(kind: 1, color: _accent, size: 84),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.shopLifetimeTagline,
                          style: const TextStyle(
                              fontSize: 13, color: AppTheme.textLight, fontStyle: FontStyle.italic)),
                      const SizedBox(height: 12),
                      if (owned)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: activeGreen.withValues(alpha: 0.18),
                            border: Border.all(color: activeGreen),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(l.shopLifetimeOwned,
                              textAlign: TextAlign.center,
                              style: AppTheme.pixelHeading(fontSize: 12, color: activeGreen)),
                        )
                      else
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              if (game.storeReady) {
                                game.buyEntitlement(_productId);
                              } else if (kDebugMode) {
                                game.unlockLifetimePremium();
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                  content: Text(AppLocalizations.of(context).shopStoreUnavailable),
                                  backgroundColor: const Color(0xFF442222),
                                  duration: const Duration(seconds: 2),
                                ));
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _accent.withValues(alpha: 0.18),
                              foregroundColor: _accent,
                              side: const BorderSide(color: _accent, width: 1.5),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            child: Text(l.shopLifetimeBuy(displayPrice),
                                style: AppTheme.pixelHeading(fontSize: 11, color: _accent)),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // EVERYTHING INCLUDED — perk chips, full width below the preview.
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Icon(Icons.auto_awesome, size: 13, color: _accent),
                  const SizedBox(width: 6),
                  Text(l.shopLifetimeIncludes,
                      style: AppTheme.pixelHeading(fontSize: 10, letterSpacing: 1.5, color: _accent)),
                ]),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final perk in perks)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: _accent.withValues(alpha: 0.12),
                          border: Border.all(color: _accent.withValues(alpha: 0.4)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(perk,
                            style: const TextStyle(fontSize: 12, color: AppTheme.textLight)),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SubCard extends StatelessWidget {
  const _SubCard({required this.sub, required this.game});
  final SubscriptionTier sub;
  final GameState game;

  @override
  Widget build(BuildContext context) {
    final active = (sub.id == 'sub_premium' && game.hasPremium) ||
                   (sub.id == 'sub_speed' && game.hasSpeedSub);
    final accent = sub.color;
    final storePrice = sub.productId != null ? game.iapService.priceFor(sub.productId!) : '';
    final displayPrice = storePrice.isNotEmpty ? storePrice : sub.price;
    const activeGreen = Color(0xFF44cc88);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accent.withValues(alpha: 0.22),
            const Color(0xFF17140F),
            accent.withValues(alpha: 0.14),
          ],
        ),
        border: Border.all(
            color: active ? activeGreen : accent.withValues(alpha: 0.6), width: 1.5),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(color: accent.withValues(alpha: 0.18), blurRadius: 14, spreadRadius: 1),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header ribbon
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [accent.withValues(alpha: 0.30), Colors.transparent],
              ),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(7)),
            ),
            child: Row(children: [
              Text(sub.icon, style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Text(AppLocalizations.of(context).shopVipSub,
                  style: AppTheme.pixelHeading(
                      fontSize: 11, letterSpacing: 2, color: accent)),
              if (sub.id == 'sub_premium') ...[
                const SizedBox(width: 8),
                _ValueBadge('MOST POPULAR', accent),
              ],
              const Spacer(),
              Text(active ? '✓ ACTIVE' : displayPrice,
                  style: AppTheme.pixelHeading(
                      fontSize: 11, color: active ? activeGreen : accent)),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 6, 14, 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Emblem preview box (mirrors the premium-skin sprite frame)
                Container(
                  width: 88,
                  height: 116,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.28),
                    border: Border.all(color: accent.withValues(alpha: 0.45)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: VipEmblem(
                      kind: sub.id == 'sub_premium' ? 1 : 0, color: accent, size: 80),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(sub.name,
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold, color: accent)),
                      const SizedBox(height: 3),
                      Text(sub.tagline,
                          style: const TextStyle(
                              fontSize: 12, color: AppTheme.textMuted, height: 1.3)),
                      const SizedBox(height: 12),
                      if (active)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: activeGreen.withValues(alpha: 0.18),
                            border: Border.all(color: activeGreen),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(AppLocalizations.of(context).shopSubscribed,
                              style: AppTheme.pixelHeading(fontSize: 11, color: activeGreen)),
                        )
                      else
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              if (sub.productId != null && game.iapService.storeAvailable) {
                                game.iapService.buyNonConsumable(sub.productId!);
                              } else if (kDebugMode) {
                                if (sub.id == 'sub_speed') {
                                  game.activateSpeedSub(30);
                                } else {
                                  game.activatePremium(30);
                                }
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                  content: Text(AppLocalizations.of(context).shopStoreUnavailable),
                                  backgroundColor: Color(0xFF442222),
                                  duration: Duration(seconds: 2),
                                ));
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: accent.withValues(alpha: 0.15),
                              foregroundColor: accent,
                              side: BorderSide(color: accent),
                            ),
                            child: Text(AppLocalizations.of(context).shopSubscribe(displayPrice),
                                style: AppTheme.pixelHeading(fontSize: 11, color: accent)),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Perks as chips (mirrors the premium skin's "INCLUDED BONUSES")
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (sub.id == 'sub_premium') ...[
                  Text(AppLocalizations.of(context).shopEverythingPlus,
                      style: TextStyle(
                          fontSize: 11,
                          fontStyle: FontStyle.italic,
                          color: accent.withValues(alpha: 0.85))),
                  const SizedBox(height: 8),
                ],
                Row(children: [
                  Icon(Icons.auto_awesome, size: 13, color: accent),
                  const SizedBox(width: 6),
                  Text(AppLocalizations.of(context).shopIncludedPerks,
                      style: AppTheme.pixelHeading(
                          fontSize: 10, letterSpacing: 1.5, color: accent)),
                ]),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final perk in sub.perks)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.12),
                          border: Border.all(color: accent.withValues(alpha: 0.4)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(perk,
                            style: const TextStyle(fontSize: 12, color: AppTheme.textLight)),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ResourceCard extends StatelessWidget {
  const _ResourceCard({required this.bundle, required this.game});
  final ResourceBundle bundle;
  final GameState game;

  @override
  Widget build(BuildContext context) {
    final canAfford = game.zcoins >= bundle.zcoinCost;
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1816),
        border: Border.all(color: bundle.color.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(children: [
        CurrencyIcon(id: bundle.resource, size: 26),
        const SizedBox(width: 10),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(bundle.name,
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: bundle.color)),
            Text('+${AppTheme.fmtNumber(bundle.amount)} ${bundle.resource}',
                style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
          ],
        )),
        GestureDetector(
          onTap: canAfford ? () {
            if (game.buyResourceBundle(bundle.id)) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text('${bundle.icon} +${AppTheme.fmtNumber(bundle.amount)} ${bundle.resource}!'),
                behavior: SnackBarBehavior.floating,
                duration: const Duration(milliseconds: 1200)));
            }
          } : null,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: canAfford ? bundle.color.withValues(alpha: 0.12) : Colors.transparent,
              border: Border.all(color: canAfford ? bundle.color : AppTheme.cardBorder),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const ZCoinIcon(size: 12, animate: false),
              const SizedBox(width: 4),
              Text('${bundle.zcoinCost}',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold,
                      color: canAfford ? bundle.color : AppTheme.textMuted)),
            ]),
          ),
        ),
      ]),
    );
  }
}

class _CosmeticCard extends StatelessWidget {
  const _CosmeticCard({required this.item, required this.game});
  final CosmeticItem item;
  final GameState game;

  @override
  Widget build(BuildContext context) {
    final owned = game.ownedCosmetics.contains(item.id);
    final equipped = switch (item.type) {
      CosmeticType.title     => game.activeTitle == item.name,
      CosmeticType.nameColor => game.activeNameColor == item.id,
      CosmeticType.frame     => game.activeFrame == item.id,
    };
    final isRM = item.isRealMoney;
    final canAfford = game.zcoins >= item.zcoinCost;

    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: equipped ? item.color.withValues(alpha: 0.08)
            : isRM ? item.color.withValues(alpha: 0.06) : const Color(0xFF1a1816),
        border: Border.all(
            color: equipped ? item.color
                : isRM ? item.color.withValues(alpha: 0.7)
                : owned ? const Color(0xFF44cc88).withValues(alpha: 0.4)
                : AppTheme.cardBorder,
            width: isRM ? 1.5 : 1),
        borderRadius: BorderRadius.circular(8),
        boxShadow: (item.glow && (equipped || isRM))
            ? [BoxShadow(color: item.color.withValues(alpha: 0.35), blurRadius: 8)]
            : null,
      ),
      child: Row(children: [
        Text(item.icon, style: const TextStyle(fontSize: 18)),
        const SizedBox(width: 10),
        Expanded(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Flexible(
                child: Text(item.name,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: item.color)),
              ),
              if (item.glow) ...[
                const SizedBox(width: 5),
                Text(AppLocalizations.of(context).shopGlow,
                    style: TextStyle(fontSize: 7, letterSpacing: 0.5,
                        fontWeight: FontWeight.bold, color: item.color.withValues(alpha: 0.8))),
              ],
              if (isRM) ...[
                const SizedBox(width: 5),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                  decoration: BoxDecoration(
                    color: item.color.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Text(AppLocalizations.of(context).shopExclusive,
                      style: TextStyle(fontSize: 7, letterSpacing: 0.5,
                          fontWeight: FontWeight.bold, color: item.color)),
                ),
              ],
            ]),
            Text(item.description, style: const TextStyle(fontSize: 9, color: AppTheme.textMuted)),
          ],
        )),
        if (equipped)
          Text(AppLocalizations.of(context).auraEquipped, style: TextStyle(fontSize: 9, color: item.color, fontWeight: FontWeight.bold))
        else if (owned)
          GestureDetector(
            onTap: () => game.equipCosmetic(item.id),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF44cc88)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(AppLocalizations.of(context).auraEquip, style: const TextStyle(fontSize: 9, color: Color(0xFF44cc88), fontWeight: FontWeight.bold)),
            ),
          )
        else if (isRM)
          // Real-money exclusive — buy via IAP (shows store price when available).
          Builder(builder: (_) {
            final price = game.storePriceFor(item.productId!);
            final ready = game.storeReady && (kIsWeb || price.isNotEmpty);
            final label = price.isNotEmpty
                ? price
                : (item.fallbackPrice.isNotEmpty ? item.fallbackPrice : 'REAL MONEY');
            return GestureDetector(
              onTap: ready ? () => game.buyEntitlement(item.productId!) : null,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: item.color.withValues(alpha: 0.15),
                  border: Border.all(color: item.color),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(label,
                    style: TextStyle(fontSize: 10, color: item.color, fontWeight: FontWeight.bold)),
              ),
            );
          })
        else
          GestureDetector(
            onTap: canAfford ? () => game.purchaseCosmetic(item.id) : null,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: canAfford ? item.color.withValues(alpha: 0.1) : Colors.transparent,
                border: Border.all(color: canAfford ? item.color : AppTheme.cardBorder),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                ZCoinIcon(size: 11, animate: false),
                const SizedBox(width: 3),
                Text('${item.zcoinCost}',
                    style: TextStyle(fontSize: 10, color: canAfford ? item.color : AppTheme.cardBorder, fontWeight: FontWeight.bold)),
              ]),
            ),
          ),
      ]),
    );
  }
}

// ─── Watch Ad card ────────────────────────────────────────────────────────────

class _WatchAdCard extends StatefulWidget {
  const _WatchAdCard({required this.game});
  final GameState game;
  @override State<_WatchAdCard> createState() => _WatchAdCardState();
}

class _WatchAdCardState extends State<_WatchAdCard> {
  bool _watching = false;
  bool _cooldown = false;
  int _adsToday = 0;
  static const int _maxAdsPerDay = 5;
  static const int _rewardPerAd  = 20;

  // Persist the daily count so the limit survives restarts and resets at
  // local midnight. Keyed by date: a new day => the stored count is ignored.
  static const _kCountKey = 'ads_watched_count';
  static const _kDateKey  = 'ads_watched_date';

  static String _todayStamp() {
    final now = DateTime.now();
    return '${now.year}-${now.month}-${now.day}';
  }

  @override
  void initState() {
    super.initState();
    _loadAdsToday();
  }

  Future<void> _loadAdsToday() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedDate = prefs.getString(_kDateKey);
      final count = savedDate == _todayStamp() ? (prefs.getInt(_kCountKey) ?? 0) : 0;
      if (mounted) setState(() => _adsToday = count);
    } catch (_) {/* fall back to in-memory 0 */}
  }

  Future<void> _persistAdsToday() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kDateKey, _todayStamp());
      await prefs.setInt(_kCountKey, _adsToday);
    } catch (_) {/* best-effort */}
  }

  void _watchAd() async {
    if (_watching || _cooldown || _adsToday >= _maxAdsPerDay) return;
    setState(() => _watching = true);

    await AdService.instance.showRewardedAd(
      placement: 'shop_rewarded',
      onRewarded: () async {
        // Grant + durably persist the reward FIRST — independent of this
        // widget's lifecycle (the GameState outlives the screen). Only after
        // the coins are safely on disk do we count the ad toward the daily
        // limit. If the app is killed mid-way the worst case is the player
        // keeps the reward but the ad isn't counted (favours the player) —
        // never the reverse (counted but unrewarded).
        widget.game.grantCrystals(_rewardPerAd);
        // (ad_watched is now logged centrally by AdService.showRewardedAd)
        await widget.game.saveToLocal();
        _adsToday++;
        await _persistAdsToday();
        if (!mounted) return; // everything below only touches the UI
        setState(() { _watching = false; _cooldown = true; });
        _showRewardBox();
        Future.delayed(const Duration(seconds: 5), () {
          if (mounted) setState(() => _cooldown = false);
        });
      },
      onFailed: () {
        if (mounted) setState(() => _watching = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(AppLocalizations.of(context).shopNoAd),
          backgroundColor: Color(0xFF2A2623),
          duration: Duration(seconds: 3),
        ));
      },
    );
  }

  void _showRewardBox() {
    if (!mounted) return;
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (_) => const _AdRewardDialog(amount: _rewardPerAd),
    );
  }

  @override
  Widget build(BuildContext context) {
    final done = _adsToday >= _maxAdsPerDay;
    final color = done ? AppTheme.cardBorder : const Color(0xFF44dd88);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: done ? AppTheme.cardBg : const Color(0xFF0a1a0a),
        border: Border.all(color: color.withValues(alpha: 0.5)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(children: [
        Text(done ? '✓' : '📺', style: TextStyle(fontSize: 22, color: color)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(AppLocalizations.of(context).shopWatchAd,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: color)),
          Text(done
              ? AppLocalizations.of(context).shopComeBackTomorrow
              : AppLocalizations.of(context).shopAdOffer(_rewardPerAd, _maxAdsPerDay - _adsToday, _maxAdsPerDay),
              style: const TextStyle(fontSize: 11, color: AppTheme.textMuted)),
        ])),
        if (!done)
          ElevatedButton(
            onPressed: (_watching || _cooldown) ? null : _watchAd,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0a2a0a),
              foregroundColor: color,
              side: BorderSide(color: color),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              disabledBackgroundColor: AppTheme.cardBg,
            ),
            child: _watching
                ? const SizedBox(width: 14, height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF44dd88)))
                : Text(_cooldown ? AppLocalizations.of(context).shopWait : AppLocalizations.of(context).shopWatch,
                    style: AppTheme.pixelHeading(fontSize: 10, color: color)),
          ),
      ]),
    );
  }
}

// ─── Ad Reward Dialog ─────────────────────────────────────────────────────────

class _AdRewardDialog extends StatelessWidget {
  const _AdRewardDialog({required this.amount});
  final int amount;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 28),
        decoration: BoxDecoration(
          color: const Color(0xFF1B1A17),
          border: Border.all(color: const Color(0xFFcc8844), width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const ZCoinIcon(size: 48),
          const SizedBox(height: 12),
          Text(AppLocalizations.of(context).shopRewardEarned,
              style: AppTheme.pixelHeading(
                  fontSize: 13, letterSpacing: 2, color: AppTheme.accentGold)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF2a1f00),
              border: Border.all(color: AppTheme.accentGold.withValues(alpha: 0.5)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(AppLocalizations.of(context).shopPlusZcoins(amount),
                style: AppTheme.pixelHeading(
                    fontSize: 22, color: AppTheme.accentGold)),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accentGold,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(AppLocalizations.of(context).shopCollect,
                  style: AppTheme.pixelHeading(
                      fontSize: 12, letterSpacing: 1, color: Colors.black)),
            ),
          ),
        ]),
      ),
    );
  }
}

// ─── Restore Purchases ────────────────────────────────────────────────────────

class _RestorePurchasesButton extends StatefulWidget {
  const _RestorePurchasesButton({required this.game});
  final GameState game;
  @override State<_RestorePurchasesButton> createState() => _RestorePurchasesButtonState();
}

class _RestorePurchasesButtonState extends State<_RestorePurchasesButton> {
  bool _restoring = false;

  Future<void> _restore() async {
    if (_restoring) return;
    setState(() => _restoring = true);
    await widget.game.iapService.restorePurchases();
    if (mounted) {
      setState(() => _restoring = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(AppLocalizations.of(context).shopPurchasesRestored),
        backgroundColor: Color(0xFF1a2a1a),
        duration: Duration(seconds: 3),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: _restoring ? null : _restore,
        child: _restoring
            ? const SizedBox(width: 14, height: 14,
                child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.textMuted))
            : Text(AppLocalizations.of(context).shopRestorePurchases,
                style: TextStyle(fontSize: 11, color: AppTheme.textMuted,
                    decoration: TextDecoration.underline)),
      ),
    );
  }
}

class _DebugGrantPanel extends StatefulWidget {
  const _DebugGrantPanel({required this.game});
  final GameState game;
  @override
  State<_DebugGrantPanel> createState() => _DebugGrantPanelState();
}

class _DebugGrantPanelState extends State<_DebugGrantPanel> {
  GameState get g => widget.game;

  void _do(VoidCallback fn) { fn(); setState(() {}); }

  Widget _section(String label, Color color, List<(String, VoidCallback)> btns) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: TextStyle(fontSize: 10, color: color, letterSpacing: 1, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Wrap(spacing: 6, runSpacing: 6, children: btns.map((b) => OutlinedButton(
          onPressed: () => _do(b.$2),
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: color),
            foregroundColor: color,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            minimumSize: const Size(0, 36),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(b.$1, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
        )).toList()),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0d1a0d),
        border: Border.all(color: const Color(0xFF44cc88).withValues(alpha: 0.7)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Row(children: [
          Icon(Icons.science, color: Color(0xFF44cc88), size: 14),
          SizedBox(width: 6),
          Text('DEBUG GRANTS', style: TextStyle(fontSize: 11, color: Color(0xFF44cc88), letterSpacing: 2, fontWeight: FontWeight.bold)),
        ]),
        const Divider(color: Color(0xFF44cc88), height: 16),

        _section('CAMPAIGN  (Stage ${g.campaignStageIndex + 1})', const Color(0xFFff6644), [
          ('SKIP TO FINAL BOSS', () => g.debugSkipToFinalBoss()),
        ]),

        _section('HERO LEVEL  (Lv ${g.hero.level})', const Color(0xFF44cc88), [
          ('+1',   () => g.debugGrantLevels(1)),
          ('+5',   () => g.debugGrantLevels(5)),
          ('+10',  () => g.debugGrantLevels(10)),
          ('→100', () => g.debugGrantLevels(100)),
        ]),

        _section('GOLD  (${g.gold})', const Color(0xFFffcc44), [
          ('+10K',  () => g.debugGrantGold(10000)),
          ('+100K', () => g.debugGrantGold(100000)),
          ('+1M',   () => g.debugGrantGold(1000000)),
          ('+10M',  () => g.debugGrantGold(10000000)),
        ]),

        _section('SHARDS  (${g.shards})', const Color(0xFF6699ff), [
          ('+100',  () => g.debugGrantShards(100)),
          ('+500',  () => g.debugGrantShards(500)),
          ('+2000', () => g.debugGrantShards(2000)),
        ]),

        _section('ECHOES  (${g.echoes})', const Color(0xFFcc88ff), [
          ('+50',  () => g.debugGrantEchoes(50)),
          ('+200', () => g.debugGrantEchoes(200)),
          ('+500', () => g.debugGrantEchoes(500)),
        ]),

        _section('MYTHRIL  (${g.mythril})', const Color(0xFFffaa44), [
          ('+10',  () => g.debugGrantMythril(10)),
          ('+50',  () => g.debugGrantMythril(50)),
          ('+200', () => g.debugGrantMythril(200)),
        ]),

        _section('ZCOINS  (${g.zcoins})', const Color(0xFFffcc00), [
          ('+100',  () => g.debugGrantZCoins(100)),
          ('+500',  () => g.debugGrantZCoins(500)),
          ('+2000', () => g.debugGrantZCoins(2000)),
        ]),

        _section('PRESTIGE SOULS  (${g.prestigeSouls})', const Color(0xFFdddddd), [
          ('+10',  () => g.debugGrantPrestigeSouls(10)),
          ('+50',  () => g.debugGrantPrestigeSouls(50)),
          ('+200', () => g.debugGrantPrestigeSouls(200)),
        ]),
        _section('TOWER SHARDS  (${g.towerShards})', const Color(0xFFee88ff), [
          ('+5',   () => g.debugGrantTowerShards(5)),
          ('+20',  () => g.debugGrantTowerShards(20)),
          ('+100', () => g.debugGrantTowerShards(100)),
        ]),
      ]),
    );
  }
}
