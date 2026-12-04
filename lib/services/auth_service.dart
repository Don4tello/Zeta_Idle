import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  FirebaseAuth get _auth => FirebaseAuth.instance;

  // The web (type 3) OAuth client from google-services.json. On Android this is
  // used as serverClientId so Firebase gets a valid ID token.
  static const _webClientId =
      '876548377875-9j3d3qhnade2rnf3i2djfd2m8odjgi72.apps.googleusercontent.com';

  // IMPORTANT: on Android, clientId MUST be null — Android resolves the client
  // from google-services.json + the app's SHA fingerprint. Passing a clientId
  // (as the old placeholder did) crashes SignInHubActivity with a NullPointer.
  // We only supply serverClientId (the web client) so Firebase Auth works.
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    serverClientId:
        (!kIsWeb && defaultTargetPlatform == TargetPlatform.android)
            ? _webClientId
            : null,
    scopes: const ['email', 'profile'],
  );

  // ── Current user ──────────────────────────────────────────────────────────

  // All getters guard against Firebase not being initialized (e.g. no valid
  // google-services config yet), so calls to these never throw.
  User? get currentUser {
    try { return _auth.currentUser; } catch (_) { return null; }
  }

  Stream<User?> get authStateChanges {
    try { return _auth.authStateChanges(); } catch (_) { return const Stream.empty(); }
  }

  bool get isGoogleSignedIn {
    try {
      final u = _auth.currentUser;
      return u != null && !u.isAnonymous;
    } catch (_) {
      return false;
    }
  }

  String? get userEmail       => currentUser?.email;
  String? get userDisplayName => currentUser?.displayName;
  String? get userPhotoUrl    => currentUser?.photoURL;

  // ── Google Sign-In ────────────────────────────────────────────────────────

  Future<User?> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null; // user cancelled

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken:     googleAuth.idToken,
      );

      // If currently anonymous, link rather than creating a new account —
      // this preserves any cloud data already written under the anonymous uid.
      final current = _auth.currentUser;
      if (current != null && current.isAnonymous) {
        try {
          final result = await current.linkWithCredential(credential);
          return result.user;
        } on FirebaseAuthException catch (e) {
          // credential already in use — fall through to normal sign-in
          if (e.code == 'credential-already-in-use') {
            final result = await _auth.signInWithCredential(credential);
            return result.user;
          }
          rethrow;
        }
      }

      final result = await _auth.signInWithCredential(credential);
      return result.user;
    } catch (_) {
      return null;
    }
  }

  // ── Cross-play Google Sign-In (Android + Web) ──────────────────────────────

  /// Ensure web sessions survive a browser refresh. No-op (and safe) on native,
  /// where persistence is always local.
  Future<void> ensureWebPersistence() async {
    if (!kIsWeb) return;
    try {
      await _auth.setPersistence(Persistence.LOCAL);
    } catch (_) {}
  }

  /// Cross-platform Google sign-in with anonymous-account LINKING. When the
  /// current user is anonymous we try to link the Google credential so the
  /// existing uid (and its referral/save data) carries over. If that Google
  /// account already has an account (`credential-already-in-use`), we switch to
  /// it and flag [GoogleSignInResult.possibleConflict] so the caller can run
  /// save-conflict resolution.
  Future<GoogleSignInResult> signInWithGoogleCrossPlay() async {
    try {
      await ensureWebPersistence();
      return kIsWeb ? await _webGoogleSignIn() : await _mobileGoogleSignIn();
    } on FirebaseAuthException catch (e) {
      return GoogleSignInResult(GoogleSignInOutcome.failed, message: e.message);
    } catch (_) {
      return const GoogleSignInResult(GoogleSignInOutcome.failed);
    }
  }

  Future<GoogleSignInResult> _webGoogleSignIn() async {
    final provider = GoogleAuthProvider()
      ..addScope('email')
      ..addScope('profile');
    final current = _auth.currentUser;
    if (current != null && current.isAnonymous) {
      try {
        final res = await current.linkWithPopup(provider);
        return GoogleSignInResult(GoogleSignInOutcome.linked, user: res.user);
      } on FirebaseAuthException catch (e) {
        // The Google account already has an account. Reuse the credential from
        // the SAME popup to sign in — opening a second popup here would be
        // blocked by the browser (it isn't a direct user gesture), which is the
        // classic "popup works but sign-in never completes" bug.
        final cred = e.credential;
        if ((e.code == 'credential-already-in-use' ||
                e.code == 'email-already-in-use') &&
            cred != null) {
          final res = await _auth.signInWithCredential(cred);
          return GoogleSignInResult(GoogleSignInOutcome.switchedToExisting,
              user: res.user, possibleConflict: true);
        }
        rethrow;
      }
    }
    final res = await _auth.signInWithPopup(provider);
    return GoogleSignInResult(GoogleSignInOutcome.switchedToExisting,
        user: res.user, possibleConflict: true);
  }

  Future<GoogleSignInResult> _mobileGoogleSignIn() async {
    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) {
      return const GoogleSignInResult(GoogleSignInOutcome.cancelled);
    }
    final googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );
    final current = _auth.currentUser;
    if (current != null && current.isAnonymous) {
      try {
        final res = await current.linkWithCredential(credential);
        return GoogleSignInResult(GoogleSignInOutcome.linked, user: res.user);
      } on FirebaseAuthException catch (e) {
        if (e.code == 'credential-already-in-use') {
          final res = await _auth.signInWithCredential(credential);
          return GoogleSignInResult(GoogleSignInOutcome.switchedToExisting,
              user: res.user, possibleConflict: true);
        }
        rethrow;
      }
    }
    final res = await _auth.signInWithCredential(credential);
    return GoogleSignInResult(GoogleSignInOutcome.switchedToExisting,
        user: res.user, possibleConflict: true);
  }

  // ── Anonymous ─────────────────────────────────────────────────────────────

  Future<User?> signInAnonymously() async {
    try {
      final credential = await _auth.signInAnonymously();
      return credential.user;
    } catch (_) {
      return null;
    }
  }

  // ── Sign out ──────────────────────────────────────────────────────────────

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  // ── Delete account ──────────────────────────────────────────────────────────

  /// Permanently delete the Firebase auth user. Returns true on success.
  /// Falls back to a plain sign-out if deletion fails (e.g. requires recent
  /// login), so the caller can still complete a best-effort wipe.
  Future<bool> deleteAccount() async {
    try {
      await _googleSignIn.signOut();
      await _auth.currentUser?.delete();
      return true;
    } catch (_) {
      try { await _auth.signOut(); } catch (_) {}
      return false;
    }
  }
}

/// Outcome of [AuthService.signInWithGoogleCrossPlay].
enum GoogleSignInOutcome {
  /// Anonymous account was linked to Google — same uid kept (data carries over).
  linked,

  /// Signed into a PRE-EXISTING Google account (the credential was already in
  /// use). The uid changed; the caller should run save-conflict resolution.
  switchedToExisting,

  /// User dismissed the Google chooser.
  cancelled,

  /// Sign-in failed.
  failed,
}

class GoogleSignInResult {
  const GoogleSignInResult(
    this.outcome, {
    this.user,
    this.possibleConflict = false,
    this.message,
  });

  final GoogleSignInOutcome outcome;
  final User? user;

  /// True when we switched to a pre-existing cloud account, so local and cloud
  /// saves may diverge and need the Save Conflict dialog.
  final bool possibleConflict;
  final String? message;

  bool get ok =>
      outcome == GoogleSignInOutcome.linked ||
      outcome == GoogleSignInOutcome.switchedToExisting;
}
