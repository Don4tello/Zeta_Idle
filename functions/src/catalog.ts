/**
 * Server-authoritative SKU catalog. MUST stay in sync with the Flutter client
 * copy at `lib/services/store_catalog.dart`, but THIS file is the source of
 * truth for price and the ZCoin amount / entitlement granted — the client never
 * sends amounts to the webhook, so a tampered client cannot credit itself.
 *
 * NOTE: subscriptions (sub_*) are intentionally NOT sold on web — Stripe
 * `mode:payment` can't model recurring billing, and we don't grant one-time
 * "passes" here. Subscriptions remain Android (Play Billing) only.
 */

export type Currency = "usd" | "eur";

export interface Sku {
  skuId: string;
  name: string;
  description: string;
  priceCents: number;
  currency: Currency;
  zcoinsAmount: number;
  bundleFlags: string[];
}

const cap = (s: string): string => s.charAt(0).toUpperCase() + s.slice(1);

// Premium class skins — one per class, $4.99, pure entitlement. The bundleFlag
// is the skuId; the client maps `skin_premium_<class>` → unlockPremiumSkin.
const SKIN_CLASSES = [
  "barbarian", "bard", "cleric", "druid", "fighter", "monk",
  "ranger", "rogue", "sorcerer", "warlock", "wizard", "paladin",
];
const skinSkus: Record<string, Sku> = Object.fromEntries(
  SKIN_CLASSES.map((c) => {
    const id = `skin_premium_${c}`;
    return [id, {
      skuId: id,
      name: `${cap(c)} Premium Skin`,
      description: `Premium ${cap(c)} class skin.`,
      priceCents: 499,
      currency: "usd" as Currency,
      zcoinsAmount: 0,
      bundleFlags: [id],
    }];
  }),
);

// Entitlement: skuId, name, desc, priceCents.
const entitlement = (
  skuId: string, name: string, description: string, priceCents: number,
): Sku => ({
  skuId, name, description, priceCents,
  currency: "usd", zcoinsAmount: 0, bundleFlags: [skuId],
});

export const CATALOG: Record<string, Sku> = {
  // ── ZCoin packs (consumables) ──────────────────────────────────────────────
  crystals_100: {skuId: "crystals_100", name: "100 ZCoins", description: "A pouch of ZCoins.", priceCents: 99, currency: "usd", zcoinsAmount: 100, bundleFlags: []},
  crystals_550: {skuId: "crystals_550", name: "550 ZCoins", description: "550 ZCoins (+10% bonus).", priceCents: 399, currency: "usd", zcoinsAmount: 550, bundleFlags: []},
  crystals_1200: {skuId: "crystals_1200", name: "1,200 ZCoins", description: "1,200 ZCoins (+20% bonus).", priceCents: 799, currency: "usd", zcoinsAmount: 1200, bundleFlags: []},
  crystals_3000: {skuId: "crystals_3000", name: "3,000 ZCoins", description: "3,000 ZCoins (+50% bonus).", priceCents: 1499, currency: "usd", zcoinsAmount: 3000, bundleFlags: []},

  // ── Starter bundles (ZCoins + entitlement flag the client grants once) ──────
  pack_starter: {skuId: "pack_starter", name: "Starter Pack", description: "A leg-up for new wardens: ZCoins + starter boosts.", priceCents: 299, currency: "usd", zcoinsAmount: 300, bundleFlags: ["pack_starter"]},
  pack_hero: {skuId: "pack_hero", name: "Hero Pack", description: "A hero's bundle of ZCoins and boosts.", priceCents: 999, currency: "usd", zcoinsAmount: 1200, bundleFlags: ["pack_hero"]},
  pack_legend: {skuId: "pack_legend", name: "Legend Pack", description: "The legend's hoard of ZCoins and boosts.", priceCents: 1999, currency: "usd", zcoinsAmount: 3000, bundleFlags: ["pack_legend"]},

  // ── Supporter / ad-free ─────────────────────────────────────────────────────
  supporter_adfree: {skuId: "supporter_adfree", name: "Ad-Free Supporter", description: "Remove ads forever and support development.", priceCents: 499, currency: "usd", zcoinsAmount: 0, bundleFlags: ["adFree", "supporter"]},

  // ── Premium class skins (generated) ─────────────────────────────────────────
  ...skinSkus,

  // ── Real-money exclusive cosmetics ──────────────────────────────────────────
  cosmetic_frame_eclipse: entitlement("cosmetic_frame_eclipse", "Eclipse Portrait Frame", "Exclusive animated portrait frame.", 299),
  cosmetic_name_prismatic: entitlement("cosmetic_name_prismatic", "Prismatic Name Colour", "Exclusive shifting name colour.", 299),
  cosmetic_title_eternal: entitlement("cosmetic_title_eternal", "Eternal Title", "Exclusive 'Eternal' hero title.", 299),

  // ── Premium pet ─────────────────────────────────────────────────────────────
  pet_premium_dragon: entitlement("pet_premium_dragon", "Premium Dragon Companion", "An exclusive dragon companion.", 499),

  // ── One-time lifetime unlock ────────────────────────────────────────────────
  lifetime_premium: entitlement("lifetime_premium", "Lifetime Premium", "Unlock all premium perks forever.", 1999),
};

export function getSku(skuId: unknown): Sku | null {
  if (typeof skuId !== "string") return null;
  return CATALOG[skuId] ?? null;
}
