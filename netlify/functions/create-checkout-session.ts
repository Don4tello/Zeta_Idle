import type { Handler } from "@netlify/functions";
import Stripe from "stripe";
import { getAdmin } from "../lib/firebaseAdmin";
import { getSku } from "../lib/catalog";

// Web origins allowed as Stripe success/cancel redirect targets.
const ALLOWED_ORIGINS = [
  "https://zetaidle.netlify.app",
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

export const handler: Handler = async (event) => {
  if (event.httpMethod !== "POST") {
    return { statusCode: 405, body: "Method Not Allowed" };
  }
  try {
    // Authenticate via the caller's Firebase ID token (anonymous or Google).
    const authz = event.headers["authorization"] || "";
    const idToken = authz.startsWith("Bearer ") ? authz.slice(7) : "";
    if (!idToken) {
      return { statusCode: 401, body: JSON.stringify({ error: "Unauthenticated" }) };
    }
    const admin = getAdmin();
    let uid: string;
    try {
      uid = (await admin.auth().verifyIdToken(idToken)).uid;
    } catch {
      return { statusCode: 401, body: JSON.stringify({ error: "Invalid token" }) };
    }

    const data = JSON.parse(event.body || "{}");
    const sku = getSku(data.skuId);
    if (!sku) {
      return { statusCode: 400, body: JSON.stringify({ error: "Unknown product" }) };
    }

    const defaultBase = ALLOWED_ORIGINS[0];
    const successUrl = isAllowedUrl(data.successUrl)
      ? (data.successUrl as string)
      : `${defaultBase}/play/?payment=success&session_id={CHECKOUT_SESSION_ID}`;
    const cancelUrl = isAllowedUrl(data.cancelUrl)
      ? (data.cancelUrl as string)
      : `${defaultBase}/play/?payment=cancelled`;

    const stripe = new Stripe(process.env.STRIPE_SECRET_KEY as string);
    const params: Stripe.Checkout.SessionCreateParams = {
      mode: "payment",
      client_reference_id: uid,
      metadata: { uid, skuId: sku.skuId },
      line_items: [{
        quantity: 1,
        price_data: {
          currency: sku.currency,
          unit_amount: sku.priceCents,
          product_data: { name: sku.name, description: sku.description },
        },
      }],
      success_url: successUrl,
      cancel_url: cancelUrl,
    };
    // Newer Stripe accounts enable "Managed Payments" by default, which requires
    // a product tax_code on every line item. We sell simple digital goods and
    // handle tax separately, so disable it per session to avoid that requirement.
    (params as unknown as Record<string, unknown>).managed_payments = { enabled: false };
    const session = await stripe.checkout.sessions.create(params);

    return {
      statusCode: 200,
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ checkoutUrl: session.url }),
    };
  } catch (err) {
    console.error("create-checkout-session failed", err);
    // TEMP debug: surface the reason (an error message, never a secret) so a
    // misconfigured env var can be pinpointed without digging through logs.
    return {
      statusCode: 500,
      body: JSON.stringify({
        error: "Could not start checkout",
        detail: (err as Error)?.message ?? String(err),
      }),
    };
  }
};
