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

## 2. Stripe on Netlify Functions (NO Firebase Blaze needed)
Web payments run on **Netlify Functions** (`netlify/functions/`), not Firebase
Cloud Functions — so your Firebase project stays on the free **Spark** plan.
Netlify bundles the TypeScript functions automatically from the root
`package.json`; no separate deploy step.

### 2a. Set Netlify environment variables
Netlify → your site → **Site configuration → Environment variables** → add three:
- `STRIPE_SECRET_KEY` — Stripe secret key (`sk_test_…` to start, `sk_live_…` for
  real charges).
- `STRIPE_WEBHOOK_SECRET` — the webhook signing secret (`whsec_…`, from step 2c).
- `FIREBASE_SERVICE_ACCOUNT` — a Firebase **service-account key** so the webhook
  can write Firestore with the Admin SDK. Get it: Firebase Console → Project
  settings → **Service accounts → Generate new private key** → paste the ENTIRE
  JSON as the value (base64 is also accepted — the function handles either).

### 2b. Deploy
**Just push to GitHub.** Netlify installs the function deps (root `package.json`)
and bundles `netlify/functions/`. Your endpoints:
- Checkout: `https://zetaidle.netlify.app/.netlify/functions/create-checkout-session`
- Webhook:  `https://zetaidle.netlify.app/.netlify/functions/stripe-webhook`

### 2c. Create the Stripe webhook
Stripe Dashboard → **Developers → Webhooks → Add endpoint**:
- **URL:** `https://zetaidle.netlify.app/.netlify/functions/stripe-webhook`
- **Event:** `checkout.session.completed`
- Copy the endpoint's **Signing secret** (`whsec_…`) into the
  `STRIPE_WEBHOOK_SECRET` Netlify env var, then redeploy (Netlify → Deploys →
  Trigger deploy, or push again).

### 2d. Catalog & redirect whitelist
- Prices / ZCoin amounts are server-authoritative in `netlify/lib/catalog.ts`
  (mirrored in `lib/services/store_catalog.dart`). Edit `catalog.ts` to change them.
- Allowed Stripe redirect origins are in both function files' `ALLOWED_ORIGINS`
  (already `https://zetaidle.netlify.app`).

## 3. Test
1. On the live site → shop → buy a ZCoin pack → Stripe **test card**
   `4242 4242 4242 4242` (any future expiry / any CVC).
2. You return to `/play?payment=success…`; the webhook credits `pendingZCoins`,
   which the open tab claims (celebratory toast), or claims on next load.

Local webhook testing with the Stripe CLI:
```
stripe listen --forward-to https://zetaidle.netlify.app/.netlify/functions/stripe-webhook
stripe trigger checkout.session.completed
```

## 4. How fulfillment flows (reference)
1. Web client POSTs to `create-checkout-session` (Netlify Function) with the
   player's Firebase ID token → gets `checkoutUrl` → redirects to Stripe Checkout.
2. On payment, Stripe calls `stripe-webhook`. It verifies the signature, then in
   one Firestore transaction (via the Admin SDK): records
   `processed_stripe_events/{id}` (idempotency), writes
   `users/{uid}/purchases/{session}`, and increments `pendingZCoins` /
   `unlockedBundles` on `users/{uid}/save_data/main`.
3. The open game tab listens (`watchCloudSave`) → sees `pendingZCoins > 0` →
   `claimPendingZCoins()` atomically folds it into the wallet and zeroes pending.

## 5. Notes / gotchas
- **Security model:** Firestore rules let a player read/write their own save but
  NOT self-credit — `pendingZCoins` can only be lowered to 0 by the client, and
  `verifiedPurchases`/`unlockedBundles` are written only by the webhook (Admin
  SDK, which bypasses rules). Amounts come from the server catalog, never the
  client.
- **Save migration:** first cloud read auto-migrates a legacy
  `zeta_idle_saves/{uid}` save into `users/{uid}/save_data/main`.
- **COOP header:** Google Sign-In popups need
  `Cross-Origin-Opener-Policy: same-origin-allow-popups` — set in
  `docs/_headers` / `netlify.toml`.
- **No Blaze / no Firebase Functions:** `firebase.json` only configures Firestore
  rules + Remote Config now; all serverless lives in `netlify/functions/`.
