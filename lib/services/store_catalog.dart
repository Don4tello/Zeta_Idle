/// Platform-agnostic store SKU catalog shared by Android (Google Play Billing)
/// and Web (Stripe Checkout). The SAME [skuId]s are used on both platforms.
///
/// IMPORTANT: this catalog is mirrored on the server in
/// `functions/src/catalog.ts`. The server is authoritative for price and the
/// ZCoin amount granted (clients never send amounts to the webhook) — keep the
/// two files in sync, but trust the server copy for fulfillment.
library;

/// A purchasable product, platform-independent.
class StoreSku {
  const StoreSku({
    required this.skuId,
    required this.name,
    required this.description,
    required this.priceCents,
    required this.currency,
    this.zcoins = 0,
    this.bundleFlags = const <String>[],
  });

  /// Stable id shared across Android product ids + Stripe metadata.
  final String skuId;
  final String name;
  final String description;

  /// Price in minor units (cents) — used for the Stripe line item + display
  /// fallback when the Play Store price query is unavailable.
  final int priceCents;

  /// ISO currency, lowercase ('usd' | 'eur').
  final String currency;

  /// ZCoins granted on fulfillment (0 for pure entitlement bundles).
  final int zcoins;

  /// Entitlement flags unlocked on fulfillment (e.g. 'adFree', 'supporter',
  /// 'pack_starter'). Written to `unlockedBundles` on the save document.
  final List<String> bundleFlags;

  /// Display price, e.g. "$3.99" / "€3.99".
  String get displayPrice {
    final symbol = switch (currency) {
      'eur' => '€',
      'usd' => r'$',
      _ => '',
    };
    return '$symbol${(priceCents / 100).toStringAsFixed(2)}';
  }
}

/// The single source of truth for products on the client.
class StoreCatalog {
  StoreCatalog._();

  /// Currency for web (Stripe) line items. Android uses the store's own
  /// localized price; this only affects the Stripe Checkout + display fallback.
  static const String webCurrency = 'usd';

  /// Premium class skins (one per class). Mirrors functions/src/catalog.ts.
  static const List<String> _skinClasses = [
    'barbarian', 'bard', 'cleric', 'druid', 'fighter', 'monk',
    'ranger', 'rogue', 'sorcerer', 'warlock', 'wizard', 'paladin',
  ];

  static StoreSku _entitlement(String id, String name, int cents) => StoreSku(
        skuId: id, name: name, description: name, priceCents: cents,
        currency: webCurrency, bundleFlags: [id],
      );

  /// All SKUs keyed by [StoreSku.skuId]. ZCoin pack ids match the existing
  /// Google Play consumable ids (`crystals_*`); bundles/skins/cosmetics/pet/
  /// lifetime reuse the existing Play product ids so the server catalog and the
  /// client agree. Subscriptions are deliberately absent (Android-only).
  static final Map<String, StoreSku> _byId = {
    'crystals_100': const StoreSku(skuId: 'crystals_100', name: '100 ZCoins', description: 'A pouch of ZCoins.', priceCents: 99, currency: webCurrency, zcoins: 100),
    'crystals_550': const StoreSku(skuId: 'crystals_550', name: '550 ZCoins', description: '550 ZCoins (+10% bonus).', priceCents: 399, currency: webCurrency, zcoins: 550),
    'crystals_1200': const StoreSku(skuId: 'crystals_1200', name: '1,200 ZCoins', description: '1,200 ZCoins (+20% bonus).', priceCents: 799, currency: webCurrency, zcoins: 1200),
    'crystals_3000': const StoreSku(skuId: 'crystals_3000', name: '3,000 ZCoins', description: '3,000 ZCoins (+50% bonus).', priceCents: 1499, currency: webCurrency, zcoins: 3000),
    'pack_starter': const StoreSku(skuId: 'pack_starter', name: 'Starter Pack', description: 'ZCoins + starter boosts.', priceCents: 299, currency: webCurrency, zcoins: 300, bundleFlags: ['pack_starter']),
    'pack_hero': const StoreSku(skuId: 'pack_hero', name: 'Hero Pack', description: 'A hero\'s bundle of ZCoins and boosts.', priceCents: 999, currency: webCurrency, zcoins: 1200, bundleFlags: ['pack_hero']),
    'pack_legend': const StoreSku(skuId: 'pack_legend', name: 'Legend Pack', description: 'The legend\'s hoard of ZCoins and boosts.', priceCents: 1999, currency: webCurrency, zcoins: 3000, bundleFlags: ['pack_legend']),
    'supporter_adfree': const StoreSku(skuId: 'supporter_adfree', name: 'Ad-Free Supporter', description: 'Remove ads forever and support development.', priceCents: 499, currency: webCurrency, bundleFlags: ['adFree', 'supporter']),
    // Premium class skins (generated).
    for (final c in _skinClasses)
      'skin_premium_$c': _entitlement(
          'skin_premium_$c', '${_cap(c)} Premium Skin', 499),
    // Real-money cosmetics.
    'cosmetic_frame_eclipse': _entitlement('cosmetic_frame_eclipse', 'Eclipse Portrait Frame', 299),
    'cosmetic_name_prismatic': _entitlement('cosmetic_name_prismatic', 'Prismatic Name Colour', 299),
    'cosmetic_title_eternal': _entitlement('cosmetic_title_eternal', 'Eternal Title', 299),
    // Premium pet + lifetime unlock.
    'pet_premium_dragon': _entitlement('pet_premium_dragon', 'Premium Dragon Companion', 499),
    'lifetime_premium': _entitlement('lifetime_premium', 'Lifetime Premium', 1999),
  };

  static String _cap(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';

  /// Immutable view of every SKU.
  static Map<String, StoreSku> get all => Map.unmodifiable(_byId);

  /// ZCoin consumable packs, in display order.
  static List<StoreSku> get zcoinPacks => const [
        'crystals_100',
        'crystals_550',
        'crystals_1200',
        'crystals_3000',
      ].map((id) => _byId[id]!).toList();

  /// Bundles (entitlement unlocks), in display order.
  static List<StoreSku> get bundles => const [
        'pack_starter',
        'pack_hero',
        'pack_legend',
        'supporter_adfree',
      ].map((id) => _byId[id]!).toList();

  /// Look up a SKU, or null if unknown. Never throws.
  static StoreSku? lookup(String? skuId) => skuId == null ? null : _byId[skuId];

  static bool isValid(String? skuId) => skuId != null && _byId.containsKey(skuId);
}
