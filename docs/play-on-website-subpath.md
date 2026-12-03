# Play Zeta Idle in the browser at zetaidle.netlify.app/play

The game is a Flutter web build hosted as a **subpath** of your existing landing
site. The landing page is untouched except for pointing "Play Now" at `/play`.

## 1. Build the game for the /play subpath
```
# from C:\ZetaIdle (use PowerShell on Windows — git-bash mangles "/play/")
flutter build web --release --base-href /play/
```
`--base-href /play/` is required so the app's assets resolve under `/play/`.
Output: `build/web/` (its index.html will contain `<base href="/play/">`).

**Build with bundled CanvasKit, then trim it (~82 MB → ~59 MB).** The gstatic
CanvasKit CDN has black-screened this game before, so we BUNDLE CanvasKit
(`--no-web-resources-cdn`, which sets `useLocalCanvasKit:true`) and trim it to
the only variant Chrome loads:
```
flutter build web --release --no-web-resources-cdn --base-href /play/
# after copying build/web → docs/play, drop the unused renderer variants:
rm -rf docs/play/canvaskit/experimental_webparagraph
rm -f  docs/play/canvaskit/*.symbols docs/play/canvaskit/skwasm* docs/play/canvaskit/wimp*
# keeps canvaskit.js + canvaskit.wasm + chromium/  (~14 MB vs 37 MB)
```
(`tool/finalize_zip.py` encodes this same trim.) Do NOT fully delete `canvaskit/`
and rely on the CDN unless you've confirmed the gstatic CDN renders in a browser
on this Flutter version — it previously showed a black screen.

## 2. Put the build into the landing site under /play/
Your landing site deploys separately to Netlify. Copy the whole build into a
`play/` folder inside whatever directory that site publishes:

```
<landing-site-publish-dir>/
├── index.html            ← your landing page (unchanged)
├── privacy-policy
├── _redirects            ← add the rule below
├── _headers              ← add the block below
└── play/                 ← copy ALL of build/web/* here
    ├── index.html
    ├── main.dart.js
    ├── flutter_bootstrap.js
    └── ...
```
If the landing site deploys from a git repo, commit `build/web/*` into its
`play/` folder (or add a build step that does the copy). If it's a drag-and-drop
deploy, drop the `play/` folder alongside `index.html` and re-upload.

## 3. Landing site redirects (SPA deep-links for the game only)
Add to the landing site's **`_redirects`** file (create it if absent). This must
sit ABOVE any catch-all `/*` rule the landing site has (first match wins):
```
/play/*   /play/index.html   200
```
This serves the Flutter app for any `/play/...` deep link WITHOUT touching the
landing page's own routes (`/`, `/privacy-policy`, anchors).

> Equivalent netlify.toml form (use ONE approach, not both):
> ```toml
> [[redirects]]
>   from = "/play/*"
>   to = "/play/index.html"
>   status = 200
> ```

## 4. Landing site headers (Google Sign-In popups)
Add to the landing site's **`_headers`** file so cross-play login popups work:
```
/play/*
  Cross-Origin-Opener-Policy: same-origin-allow-popups
```

## 5. Point "Play Now" at the game
In the landing page HTML, change the **Play Now** nav link / CTA button from the
anchor/Play-Store link to:
```html
<a href="/play/">Play Now</a>
```
(Optionally keep the Android download button too.)

## 6. Firebase / Google console (one-time, required for sign-in + Stripe)
Because the game now lives on `zetaidle.netlify.app`, authorize that origin:
- **Firebase → Authentication → Settings → Authorized domains:** add
  `zetaidle.netlify.app`.
  https://console.firebase.google.com/project/zetaidle-20260602-01/authentication/settings
- **Google Cloud → Credentials → Web OAuth client** (…`9j3d3qhnade2rnf3i2djfd2m8odjgi72`)
  → **Authorized JavaScript origins:** add `https://zetaidle.netlify.app`.
  https://console.cloud.google.com/apis/credentials?project=zetaidle-20260602-01
- Stripe redirect origins already include `https://zetaidle.netlify.app`
  (`functions/src/index.ts` → `ALLOWED_ORIGINS`). The web client auto-returns to
  the current `/play` URL after checkout (via `Uri.base`), so purchases fulfil
  and the ZCoins are claimed on return.

## Notes
- The repo's root `netlify.toml` is for hosting the game as its OWN site
  (base-href `/`); it is NOT used for this subpath setup — the landing site's
  `_redirects`/`_headers` above are what matter here.
- Firebase itself works fine cross-origin; only Auth + Stripe need the domain
  whitelisted, per step 6.
- Re-run step 1 + redeploy whenever you ship a new web version.
