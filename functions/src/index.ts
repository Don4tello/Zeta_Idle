/**
 * Zeta Idle — Stripe web payments (Firebase Functions v2, Node 22).
 *
 *  • createStripeCheckoutSession (callable): authenticated players start a
 *    Stripe Checkout Session for a catalog SKU; returns { checkoutUrl }.
 *  • stripeWebhook (HTTPS): Stripe calls this on payment events. On a paid
 *    `checkout.session.completed` it idempotently credits pendingZCoins /
 *    bundle unlocks onto users/{uid}/save_data/main and writes a receipt.
 *
 * Secrets (set with `firebase functions:secrets:set ...`):
 *   STRIPE_SECRET_KEY      — Stripe restricted/secret API key.
 *   STRIPE_WEBHOOK_SECRET  — the signing secret for the webhook endpoint.
 */

import {setGlobalOptions} from "firebase-functions/v2";
import {onCall, onRequest, HttpsError} from "firebase-functions/v2/https";
import {defineSecret} from "firebase-functions/params";
import * as logger from "firebase-functions/logger";
import * as admin from "firebase-admin";
import Stripe from "stripe";

import {getSku} from "./catalog";

admin.initializeApp();
const db = admin.firestore();

const STRIPE_SECRET_KEY = defineSecret("STRIPE_SECRET_KEY");
const STRIPE_WEBHOOK_SECRET = defineSecret("STRIPE_WEBHOOK_SECRET");

setGlobalOptions({region: "us-central1", maxInstances: 10});

/**
 * Web origins allowed as Stripe success/cancel redirect targets. Keep this in
 * lockstep with where the web build is hosted. localhost entries are for local
 * `flutter run -d chrome` / emulator testing.
 */
const ALLOWED_ORIGINS = [
  "https://zetaidle.netlify.app",
  "https://play.pixelpicked.com",
  "https://pixelpicked.com",
  "http://localhost:5000",
  "http://localhost:8080",
];

function isAllowedUrl(url: unknown): url is string {
  if (typeof url !== "string" || url.length === 0) return false;
  try {
    const u = new URL(url);
    return ALLOWED_ORIGINS.some((o) => url.startsWith(o)) &&
      (u.protocol === "https:" || u.hostname === "localhost");
  } catch {
    return false;
  }
}

// ── createStripeCheckoutSession (callable) ────────────────────────────────────
export const createStripeCheckoutSession = onCall(
  {secrets: [STRIPE_SECRET_KEY]},
  async (request) => {
    if (!request.auth) {
      throw new HttpsError("unauthenticated", "Sign in to make a purchase.");
    }
    const uid = request.auth.uid;
    const data = (request.data ?? {}) as Record<string, unknown>;

    const sku = getSku(data.skuId);
    if (!sku) {
      throw new HttpsError("invalid-argument", "Unknown product.");
    }

    const defaultBase = ALLOWED_ORIGINS[0];
    const successUrl = isAllowedUrl(data.successUrl) ?
      (data.successUrl as string) :
      `${defaultBase}/?payment=success&session_id={CHECKOUT_SESSION_ID}`;
    const cancelUrl = isAllowedUrl(data.cancelUrl) ?
      (data.cancelUrl as string) :
      `${defaultBase}/?payment=cancelled`;

    const stripe = new Stripe(STRIPE_SECRET_KEY.value());
    try {
      const session = await stripe.checkout.sessions.create({
        mode: "payment",
        client_reference_id: uid,
        metadata: {uid, skuId: sku.skuId},
        line_items: [
          {
            quantity: 1,
            price_data: {
              currency: sku.currency,
              unit_amount: sku.priceCents,
              product_data: {
                name: sku.name,
                description: sku.description,
              },
            },
          },
        ],
        success_url: successUrl,
        cancel_url: cancelUrl,
      });
      return {checkoutUrl: session.url};
    } catch (err) {
      logger.error("createStripeCheckoutSession failed", err);
      throw new HttpsError("internal", "Could not start checkout.");
    }
  },
);

// ── stripeWebhook (HTTPS) ─────────────────────────────────────────────────────
export const stripeWebhook = onRequest(
  {secrets: [STRIPE_SECRET_KEY, STRIPE_WEBHOOK_SECRET]},
  async (req, res) => {
    const sig = req.headers["stripe-signature"];
    if (!sig) {
      res.status(400).send("Missing signature.");
      return;
    }
    const stripe = new Stripe(STRIPE_SECRET_KEY.value());

    let event: Stripe.Event;
    try {
      event = stripe.webhooks.constructEvent(
        req.rawBody, // v2 onRequest exposes the raw body for signature checks
        sig,
        STRIPE_WEBHOOK_SECRET.value(),
      );
    } catch (err) {
      logger.warn("Webhook signature verification failed", err);
      res.status(400).send(`Webhook Error: ${(err as Error).message}`);
      return;
    }

    if (event.type !== "checkout.session.completed") {
      res.json({received: true, ignored: event.type});
      return;
    }

    const session = event.data.object as Stripe.Checkout.Session;
    if (session.payment_status !== "paid") {
      res.json({received: true, unpaid: true});
      return;
    }

    const uid =
      (session.metadata?.uid as string | undefined) ??
      (session.client_reference_id ?? undefined);
    const sku = getSku(session.metadata?.skuId);
    if (!uid || !sku) {
      logger.error("Webhook missing uid/sku", {
        uid,
        skuId: session.metadata?.skuId,
      });
      res.json({received: true, skipped: true});
      return;
    }

    try {
      await db.runTransaction(async (tx) => {
        // 1. Idempotency: skip if we've already processed this Stripe event.
        const eventRef = db.collection("processed_stripe_events").doc(event.id);
        const eventSnap = await tx.get(eventRef);
        if (eventSnap.exists) return;

        const saveRef = db.doc(`users/${uid}/save_data/main`);
        const purchaseRef = db.doc(`users/${uid}/purchases/${session.id}`);

        // 2. Receipt (owner-readable, admin-written only).
        tx.set(purchaseRef, {
          skuId: sku.skuId,
          zcoinsAmount: sku.zcoinsAmount,
          bundleFlags: sku.bundleFlags,
          amountTotal: session.amount_total,
          currency: session.currency,
          sessionId: session.id,
          eventId: event.id,
          createdAt: admin.firestore.FieldValue.serverTimestamp(),
        });

        // 3. Credit the save: pendingZCoins (claimed by the client) + bundles.
        const update: Record<string, unknown> = {
          verifiedPurchases: admin.firestore.FieldValue.arrayUnion(session.id),
        };
        if (sku.zcoinsAmount > 0) {
          update.pendingZCoins = admin.firestore.FieldValue.increment(
            sku.zcoinsAmount,
          );
        }
        if (sku.bundleFlags.length > 0) {
          update.unlockedBundles = admin.firestore.FieldValue.arrayUnion(
            ...sku.bundleFlags,
          );
        }
        tx.set(saveRef, update, {merge: true});

        // 4. Mark processed (same transaction = atomic with the credit).
        tx.set(eventRef, {
          type: event.type,
          uid,
          skuId: sku.skuId,
          sessionId: session.id,
          processedAt: admin.firestore.FieldValue.serverTimestamp(),
        });
      });
      res.json({received: true, credited: true});
    } catch (err) {
      logger.error("Webhook fulfillment transaction failed", err);
      res.status(500).send("Fulfillment failed.");
    }
  },
);
