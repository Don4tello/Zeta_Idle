/**
 * Firebase Admin init for Netlify Functions. The service-account JSON is read
 * from the FIREBASE_SERVICE_ACCOUNT env var (raw JSON string or base64-encoded).
 * The Admin SDK writes to Firestore bypassing security rules — which is exactly
 * how the webhook credits purchases the client isn't allowed to credit itself.
 */
import * as admin from "firebase-admin";

function loadServiceAccount(): admin.ServiceAccount {
  const raw = process.env.FIREBASE_SERVICE_ACCOUNT;
  if (!raw) throw new Error("FIREBASE_SERVICE_ACCOUNT env var is not set");
  const json = raw.trim().startsWith("{")
    ? raw
    : Buffer.from(raw, "base64").toString("utf8");
  return JSON.parse(json) as admin.ServiceAccount;
}

export function getAdmin(): typeof admin {
  if (admin.apps.length === 0) {
    admin.initializeApp({ credential: admin.credential.cert(loadServiceAccount()) });
  }
  return admin;
}
