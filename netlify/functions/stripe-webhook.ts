import type { Handler } from "@netlify/functions";
import Stripe from "stripe";
import { getAdmin } from "../lib/firebaseAdmin";
import { getSku } from "../lib/catalog";

export const handler: Handler = async (event) => {
  if (event.httpMethod !== "POST") {
    return { statusCode: 405, body: "Method Not Allowed" };
  }
  const sig = event.headers["stripe-signature"];
  if (!sig) {
    return { statusCode: 400, body: "Missing signature" };
  }

  const stripe = new Stripe(process.env.STRIPE_SECRET_KEY as string);

  // Stripe signature verification needs the EXACT raw body.
  const payload = event.isBase64Encoded && event.body
    ? Buffer.from(event.body, "base64")
    : (event.body || "");

  let stripeEvent: Stripe.Event;
  try {
    stripeEvent = stripe.webhooks.constructEvent(
      payload,
      sig,
      process.env.STRIPE_WEBHOOK_SECRET as string,
    );
  } catch (err) {
    return { statusCode: 400, body: `Webhook Error: ${(err as Error).message}` };
  }

  if (stripeEvent.type !== "checkout.session.completed") {
    return { statusCode: 200, body: JSON.stringify({ received: true, ignored: stripeEvent.type }) };
  }

  const session = stripeEvent.data.object as Stripe.Checkout.Session;
  if (session.payment_status !== "paid") {
    return { statusCode: 200, body: JSON.stringify({ received: true, unpaid: true }) };
  }

  const uid = (session.metadata?.uid as string | undefined) ??
    (session.client_reference_id ?? undefined);
  const sku = getSku(session.metadata?.skuId);
  if (!uid || !sku) {
    return { statusCode: 200, body: JSON.stringify({ received: true, skipped: true }) };
  }

  const admin = getAdmin();
  const db = admin.firestore();
  const FieldValue = admin.firestore.FieldValue;

  try {
    await db.runTransaction(async (tx) => {
      // 1. Idempotency guard.
      const eventRef = db.collection("processed_stripe_events").doc(stripeEvent.id);
      if ((await tx.get(eventRef)).exists) return;

      const saveRef = db.doc(`users/${uid}/save_data/main`);
      const purchaseRef = db.doc(`users/${uid}/purchases/${session.id}`);

      // 2. Receipt.
      tx.set(purchaseRef, {
        skuId: sku.skuId,
        zcoinsAmount: sku.zcoinsAmount,
        bundleFlags: sku.bundleFlags,
        amountTotal: session.amount_total,
        currency: session.currency,
        sessionId: session.id,
        eventId: stripeEvent.id,
        createdAt: FieldValue.serverTimestamp(),
      });

      // 3. Credit the save (client claims pendingZCoins; bundles granted once).
      const update: Record<string, unknown> = {
        verifiedPurchases: FieldValue.arrayUnion(session.id),
      };
      if (sku.zcoinsAmount > 0) {
        update.pendingZCoins = FieldValue.increment(sku.zcoinsAmount);
      }
      if (sku.bundleFlags.length > 0) {
        update.unlockedBundles = FieldValue.arrayUnion(...sku.bundleFlags);
      }
      tx.set(saveRef, update, { merge: true });

      // 4. Mark processed (atomic with the credit).
      tx.set(eventRef, {
        type: stripeEvent.type,
        uid,
        skuId: sku.skuId,
        sessionId: session.id,
        processedAt: FieldValue.serverTimestamp(),
      });
    });
    return { statusCode: 200, body: JSON.stringify({ received: true, credited: true }) };
  } catch (err) {
    console.error("webhook fulfillment failed", err);
    return { statusCode: 500, body: "Fulfillment failed" };
  }
};
