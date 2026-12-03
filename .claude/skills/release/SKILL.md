---
name: release
description: Use when the user wants to cut/ship a Zeta Idle Play Store release or build a release AAB ("build the aab", "ship a release", "cut build N", "release the referral update"). Runs the full release checklist so nothing is skipped — version bump, in-app patch note, localized Play Console release notes for all 9 locales, optional Firestore rules deploy, and the prod AAB build. Optional argument: a short headline of what's in the release (e.g. `/release referral program`).
---

# Zeta Idle — Release

Produce a complete, consistent Play Store release. Execute every step autonomously
(no "ready to proceed?" pauses). Do NOT upload to Play or publish — stop at producing
the signed AAB + release notes and report the artifact path, unless the user explicitly
asks you to upload.

`$ARGUMENTS` (optional) = a short headline of the release's main feature(s). Use it to
seed the patch note + release notes. If empty, infer the headline from the git diff / the
work done this session.

## Project facts (verify, don't assume)
- **Code repo:** `C:\ZetaIdle` (run all `flutter`/`firebase` commands from there).
- **Firebase project:** `zetaidle-20260602-01`.
- **Version line:** `pubspec.yaml` → `version: 0.1.0+<build>`. The `+<build>` is the
  Android **versionCode** and MUST equal the new patch-note `build`.
- **Flavors:** `prod` → applicationId `com.zetaidle.app` (the Play Store build);
  `dev` → `com.zetaidle.app.dev`. Release signing comes from `android/key.properties`.

## Steps

### 1. Preconditions
- Read current build number from `pubspec.yaml`. New build = current + 1.
- If dependencies changed this release: `flutter pub get` (from `C:\ZetaIdle`).
- `flutter analyze lib` → must be **0 errors** (info/warning lints are OK). Fix errors first.
- If any **shared WebP / web-build assets** changed, smoke-test the native app before
  shipping (web and native share those assets — see the web-demo note in memory).

### 2. Bump the version
- Edit `pubspec.yaml`: `version: 0.1.0+<newBuild>`.
- **versionCode collisions:** Play rejects a versionCode already uploaded to ANY track,
  even a draft. If the next number might collide, jump clear — gaps are harmless. Only the
  single highest bundle stays attached to a release; older ones get shadowed and must be
  removed in the Console.

### 3. In-app patch note (the "What's New" sheet)
- Edit `lib/data/patch_notes.dart` → prepend a new `PatchNote` at the TOP of `kPatchNotes`
  (newest first). `build:` MUST equal the new versionCode. Fields: `build`, `title`
  (short headline), `date` ('YYYY-MM-DD', today), `changes` (list of short, player-facing
  strings). Keep the voice of the existing entries.

### 4. Localized Play Console release notes
Write one file per locale at:
`C:\ZetaIdle\fastlane\metadata\android\<locale>\changelogs\<versionCode>.txt`

**The 9 live locales (exact codes — match the Play Console release boxes):**
`en-GB`, `de-DE`, `es-419`, `fr-FR`, `it-IT`, `ja-JP`, `ko-KR`, `pl-PL`, `pt-BR`

Rules:
- **≤ 500 characters each** (Play's hard limit). Verify with
  `for f in fastlane/metadata/android/*/changelogs/<versionCode>.txt; do wc -m "$f"; done`.
- Translate naturally; these are store-facing. Mirror the in-app **menu labels** where the
  note references a path (cross-check against `lib/l10n/app_<lang>.arb` if unsure).
- **Currency term per locale:** German = `Z-Coins`; Italian = `ZCoin`; everyone else =
  `ZCoins` (match the in-app ARB spelling).
- **Regional variants:** `es-419` → "Configuración", "ingresen" (LatAm, not Spain's
  "Ajustes"); `pt-BR` → "Compartilhe / Configurações / bônus" (Brazil, not Portugal's
  "Partilha / Definições / bónus").
- Keep game proper-nouns verbatim across all locales (e.g. **"Tier 0"**) so store text
  matches what players see in-game.
- Remove any stale locale folders that don't match the 9 codes above (we previously had
  en-US/es-ES/pt-PT by mistake).

These files are `fastlane supply` / Gradle Play Publisher compatible AND double as
copy-paste text. After writing, print all 9 blocks in the chat in
`<locale>…</locale>` form so the user can paste them straight into the console.

### 5. Firestore rules (only if rules changed this release)
- Rules live in `C:\ZetaIdle\firestore.rules` (single source — contains saves, leaderboards,
  guilds, referral, etc.; the default-deny tail must stay last). MERGE, never overwrite.
- Compile-check: `firebase deploy --only firestore:rules --dry-run`.
- Deploy: `firebase deploy --only firestore:rules` (project `zetaidle-20260602-01`).

### 6. Build the prod AAB
Always use the **flavor-aware** command — plain `flutter build appbundle` falsely reports
"Gradle build failed to produce an .aab" because of the flavors:

```
flutter build appbundle --release --flavor prod
```

Artifact: `build/app/outputs/bundle/prodRelease/app-prod-release.aab`.

(Phone/sideload test build, if the user asks for one: `flutter build apk --release --flavor dev`
→ id `com.zetaidle.app.dev`, installs alongside the Play app. The `.dev` client is registered
in `android/app/google-services.json`.)

### 7. Verify & report
- Confirm the AAB exists and note its size + the embedded version (`0.1.0+<build>`).
- Report: new build number, patch-note title, the 9 release-note blocks, whether rules were
  deployed, and the AAB path. Flag anything skipped (e.g. "rules unchanged — not deployed").
- Do NOT upload/publish unless explicitly asked.
