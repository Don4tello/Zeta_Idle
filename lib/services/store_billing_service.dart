import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:url_launcher/url_launcher.dart';

import 'iap_service.dart';
import 'store_catalog.dart';

/// Outcome of a [StoreBillingService.purchase] call. On Android a successful
/// result means the store flow was launched (fulfillment arrives async via the
/// IAP purchase stream); on Web it means Stripe Checkout was opened (fulfillment
/// arrives async via the Firestore `pendingZCoins` listener).
class BillingResult {
  const BillingResult(this.ok, {this.message, this.checkoutUrl});
  final bool ok;
  final String? message;
  final String? checkoutUrl; // web only
  static const BillingResult launched = BillingResult(true);
}

/// Platform-agnostic store front. Same [StoreCatalog] SKUs on every platform:
///  • Android (`!kIsWeb`): delegates to Google Play Billing via [IapService].
///  • Web (`kIsWeb`): creates a Stripe Checkout Session through the
///    `createStripeCheckoutSession` callable Cloud Function and opens it.
///
/// Fulfillment is never trusted to the client: Android grants come from the
/// verified IAP purchase stream; Web grants come from the Stripe webhook writing
/// `pendingZCoins` to the save doc, which the client then claims.
class StoreBillingService {
  StoreBillingService({
    IapService? iap,
    FirebaseFunctions? functions,
  })  : _iap = iap,
        _functions = functions;

  final IapService? _iap; // present on native; null on web
  final FirebaseFunctions? _functions;

  FirebaseFunctions get _fns => _functions ?? FirebaseFunctions.instance;

  bool get isWeb => kIsWeb;

  /// Whether a purchase can be initiated on this platform. Web always offers
  /// Stripe Checkout; Android depends on the Play Billing client being ready.
  bool get canPurchase => kIsWeb ? true : (_iap?.storeAvailable ?? false);

  /// Localised/display price for a SKU. On Android prefers the live store price;
  /// otherwise falls back to the catalog's display price.
  String displayPrice(String skuId) {
    final iap = _iap;
    if (!kIsWeb && iap != null) {
      final live = iap.priceFor(skuId);
      if (live.isNotEmpty) return live;
    }
    return StoreCatalog.lookup(skuId)?.displayPrice ?? '';
  }

  /// Begin a purchase for [skuId]. [successUrl]/[cancelUrl] are only used on Web
  /// (Stripe redirect targets) and must be whitelisted server-side.
  Future<BillingResult> purchase(
    String skuId, {
    String? successUrl,
    String? cancelUrl,
  }) async {
    if (!StoreCatalog.isValid(skuId)) {
      return const BillingResult(false, message: 'Unknown product.');
    }
    return kIsWeb
        ? _purchaseWeb(skuId, successUrl: successUrl, cancelUrl: cancelUrl)
        : _purchaseAndroid(skuId);
  }

  // ── Android (Google Play Billing) ───────────────────────────────────────────
  Future<BillingResult> _purchaseAndroid(String skuId) async {
    final iap = _iap;
    if (iap == null) {
      return const BillingResult(false, message: 'Billing unavailable.');
    }
    // ZCoin packs are consumables; everything else is a one-time entitlement.
    if (skuId.startsWith('crystals_')) {
      await iap.buyConsumable(skuId);
    } else {
      await iap.buyNonConsumable(skuId);
    }
    return BillingResult.launched; // fulfillment arrives via the purchase stream
  }

  // ── Web (Stripe Checkout via Callable Function) ─────────────────────────────
  Future<BillingResult> _purchaseWeb(
    String skuId, {
    String? successUrl,
    String? cancelUrl,
  }) async {
    try {
      // Default the redirect targets to the CURRENT page (works at any hosting
      // path, e.g. the /play subpath) so Stripe returns the player to the game.
      final here = Uri.base; // on web this is the live browser URL
      final base = '${here.origin}${here.path}';
      final success = successUrl ?? '$base?payment=success&session_id={CHECKOUT_SESSION_ID}';
      final cancel = cancelUrl ?? '$base?payment=cancelled';

      final callable = _fns.httpsCallable('createStripeCheckoutSession');
      final resp = await callable.call<Map<String, dynamic>>({
        'skuId': skuId,
        'successUrl': success,
        'cancelUrl': cancel,
      });
      final url = resp.data['checkoutUrl'] as String?;
      if (url == null || url.isEmpty) {
        return const BillingResult(false, message: 'Could not start checkout.');
      }
      final uri = Uri.parse(url);
      // Same-tab redirect is the most reliable for Stripe Checkout on web; the
      // success URL returns the player to the game with ?payment=success.
      final launched = await launchUrl(uri, webOnlyWindowName: '_self');
      return launched
          ? BillingResult(true, checkoutUrl: url)
          : const BillingResult(false, message: 'Could not open checkout.');
    } on FirebaseFunctionsException catch (e) {
      return BillingResult(false, message: e.message ?? 'Checkout failed.');
    } catch (_) {
      return const BillingResult(false, message: 'Checkout failed.');
    }
  }
}
