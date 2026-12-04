# Zeta Idle — Web Build, Cross-Play & Stripe Setup

End-to-end checklist to ship the web build with Android↔Web cross-play (Google
Sign-In) and Stripe web payments. Code is implemented; these are the
console/secret/deploy steps that only you can perform.

## 1. Firebase — register a Web app + Google Sign-In
1. Firebase Console → Project settings → **Your apps → Add app → Web**. Copy the
   generated `apiKey` and `appId`.
2. Paste them into `lib/firebase_options.dart` → `FirebaseOptions web` (replace
   `YOUR_WEB_API_KEY` / `YOUR_WEB_APP_ID`). `projectId`, `messagingSenderId`,
   `storageBucket`, `authDomain` are already filled.
   - Or just run `flutterfire configure` and let it write the web block.
3. Firebase Console → **Authentication → Sign-in method → Google → Enable**.
4. Google Cloud Console → **APIs & Services → Credentials → the Web OAuth 2.0
   Client ID**:
   - **Authorized JavaScript origins:** add `https://zetaidle.netlify.app` and
     `http://localhost:8080` (local dev).
   - **Authorized redirect URIs:** add
     `https://zetaidle-20260602-01.firebaseapp.com/__/auth/handler`
     (Firebase auth handler — usually auto-added when you enable the Google
     provider).
5. Put the Web OAuth client ID into `web/index.html` →
   `<meta name="google-signin-client_id" content="…apps.googleusercontent.com">`
   (already set to this project's web client).
6. Firebase Console → **Authentication → Settings → Authorized domains**: add
   `zetaidle.netlify.app` (`localhost` is authorized by default for dev).

## 2. Stripe — keys, product, webhook
1. Get your Stripe **Secret key** (`sk_live_…` / `sk_test_…`).
2. Set the Firebase secrets (used by the Functions):
   ```
   firebase functions:secrets:set STRIPE_SECRET_KEY
   firebase functions:secrets:set STRIPE_WEBHOOK_SECRET
   ```
   (You'll get the webhook secret in step 4.)
3. The SKU catalog is defined in code (`functions/src/catalog.ts` — the
   server-authoritative copy, mirrored in `lib/services/store_catalog.dart`).
   No Stripe dashboard Products are required: prices are created inline per
   Checkout Session. Edit `catalog.ts` to change prices/ZCoin amounts.
4. After the first deploy (step 5), create the webhook endpoint in Stripe
   Dashboard → **Developers → Webhooks → Add endpoint**:
   - URL: `https://us-central1-zetaidle-20260602-01.cloudfunctions.net/stripeWebhook`
     (the deploy prints the exact URL).
   - Events: **`checkout.session.completed`**.
   - Copy the endpoint's **Signing secret** (`whsec_…`) and run
     `firebase functions:secrets:set STRIPE_WEBHOOK_SECRET` with it, then
     redeploy functions.
5. Edit `functions/src/index.ts` → `ALLOWED_ORIGINS` so your real web domains are
   whitelisted as Stripe success/cancel redirect targets.

## 3. Deploy
```
# From the repo root (C:\ZetaIdle)
flutter build web --release                 # outputs build/web
cd functions && npm install && cd ..         # one-time / on dep change
firebase deploy --only hosting,functions,firestore:rules
```
Hosting serves `build/web` (SPA rewrites + caching configured in `firebase.json`).
To host elsewhere (Netlify / Cloudflare Pages), `netlify.toml` and `web/_headers`
are provided — publish `build/web`.

## 4. Test Stripe webhooks locally (Stripe CLI)
```
# Terminal 1 — forward events to the deployed (or emulated) webhook:
stripe listen --forward-to https://us-central1-zetaidle-20260602-01.cloudfunctions.net/stripeWebhook
#   → prints a whsec_… ; use it for STRIPE_WEBHOOK_SECRET when testing.

# Terminal 2 — fire a test event:
stripe trigger checkout.session.completed
```
For a full local loop, run `firebase emulators:start --only functions,firestore`
and point `stripe listen --forward-to http://localhost:5001/zetaidle-20260602-01/us-central1/stripeWebhook`.

## 5. How fulfillment flows (reference)
1. Web client calls the `createStripeCheckoutSession` callable → gets
   `checkoutUrl` → redirects to Stripe Checkout.
2. On payment, Stripe calls `stripeWebhook`. It verifies the signature, then in
   one Firestore transaction: records `processed_stripe_events/{id}`
   (idempotency), writes `users/{uid}/purchases/{session}`, and increments
   `pendingZCoins` / `unlockedBundles` on `users/{uid}/save_data/main`.
3. The open game tab is listening (`watchCloudSave`) → sees `pendingZCoins > 0`
   → `claimPendingZCoins()` atomically folds it into the wallet, shows the
   celebratory toast, and zeroes pending. If the tab was closed, the claim runs
   on next load.

## 6. Notes / gotchas
- **Security model:** Firestore rules let a player read/write their own save but
  NOT self-credit — `pendingZCoins` can only be lowered to 0 by the client, and
  `verifiedPurchases`/`unlockedBundles` are written only by the webhook (Admin
  SDK, which bypasses rules). Amounts come from the server catalog, never the
  client.
- **Save migration:** first cloud read auto-migrates a legacy
  `zeta_idle_saves/{uid}` save into `users/{uid}/save_data/main`, so existing
  signed-in players keep their progress.
- **COOP header:** Google Sign-In popups need
  `Cross-Origin-Opener-Policy: same-origin-allow-popups` — already set in
  `firebase.json` / `netlify.toml` / `web/_headers`.
- **Node 22** is required for the Functions runtime (`functions/package.json`
  `engines.node`).
