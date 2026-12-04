import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

import 'iap_service.dart';
import 'store_catalog.dart';

/// Outcome of a [StoreBillingService.purchase] call. On Android a successful
/// result means the store flow launched (fulfillment arrives async via the IAP
/// purchase stream); on Web it means Stripe Checkout was opened (fulfillment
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
///  • Web (`kIsWeb`): creates a Stripe Checkout Session through a **Netlify
///    Function** (`/.netlify/functions/create-checkout-session`), authenticated
///    with the player's Firebase ID token, and opens the returned URL.
///
/// Fulfillment is never trusted to the client: Android grants come from the
/// verified IAP purchase stream; Web grants come from the Stripe webhook (a
/// Netlify Function) writing `pendingZCoins` to the save doc, which the client
/// then claims.
class StoreBillingService {
  StoreBillingService({IapService? iap, http.Client? httpClient})
      : _iap = iap,
        _http = httpClient ?? http.Client();

  final IapService? _iap; // present on native; null on web
  final http.Client _http;

  /// Path to the Netlify checkout function, relative to the current site origin.
  static const String _checkoutPath =
      '/.netlify/functions/create-checkout-session';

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
    if (skuId.startsWith('crystals_')) {
      await iap.buyConsumable(skuId);
    } else {
      await iap.buyNonConsumable(skuId);
    }
    return BillingResult.launched;
  }

  // ── Web (Stripe Checkout via Netlify Function) ──────────────────────────────
  Future<BillingResult> _purchaseWeb(
    String skuId, {
    String? successUrl,
    String? cancelUrl,
  }) async {
    try {
      final token = await FirebaseAuth.instance.currentUser?.getIdToken();
      if (token == null) {
        return const BillingResult(false, message: 'Sign in to purchase.');
      }

      // Default the redirect targets to the CURRENT page (works at the /play
      // subpath) so Stripe returns the player to the game.
      final here = Uri.base; // on web this is the live browser URL
      final base = '${here.origin}${here.path}';
      final success =
          successUrl ?? '$base?payment=success&session_id={CHECKOUT_SESSION_ID}';
      final cancel = cancelUrl ?? '$base?payment=cancelled';

      final endpoint = Uri.parse('${here.origin}$_checkoutPath');
      final resp = await _http.post(
        endpoint,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'skuId': skuId,
          'successUrl': success,
          'cancelUrl': cancel,
        }),
      );
      if (resp.statusCode != 200) {
        return BillingResult(false,
            message: 'Could not start checkout (${resp.statusCode}).');
      }
      final data = jsonDecode(resp.body) as Map<String, dynamic>;
      final url = data['checkoutUrl'] as String?;
      if (url == null || url.isEmpty) {
        return const BillingResult(false, message: 'Could not start checkout.');
      }
      // Same-tab redirect is the most reliable for Stripe Checkout on web.
      final launched = await launchUrl(Uri.parse(url), webOnlyWindowName: '_self');
      return launched
          ? BillingResult(true, checkoutUrl: url)
          : const BillingResult(false, message: 'Could not open checkout.');
    } catch (_) {
      return const BillingResult(false, message: 'Checkout failed.');
    }
  }
}
