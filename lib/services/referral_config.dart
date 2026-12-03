/// Shared constants + helpers for the Player Referral Program.
///
/// Kept dependency-free so it can be imported by services, the game state, and
/// UI without pulling in Firebase.
class ReferralConfig {
  ReferralConfig._();

  // ── Economy ────────────────────────────────────────────────────────────────
  /// Max referrals that pay out to a single inviter. Slots beyond this still let
  /// the invitee redeem, but grant the inviter 0 ZCoins.
  static const int maxRewardedReferrals = 5;

  /// ZCoins credited to the inviter per qualified invitee (Tier 0 cleared).
  static const int inviterRewardPerReferral = 500;

  /// Total an inviter can ever earn from referrals.
  static const int maxInviterReward =
      maxRewardedReferrals * inviterRewardPerReferral; // 2,500

  /// One-time ZCoins credited to a new player who applies a valid code.
  static const int inviteeWelcomeBonus = 150;

  /// Manual code entry is only allowed within this window after first launch.
  /// (Install-referrer attribution bypasses the window — it is proven fresh.)
  static const Duration manualEntryWindow = Duration(hours: 24);

  // ── Code format ────────────────────────────────────────────────────────────
  static const String codePrefix = 'ZETA-';
  static const int codeBodyLength = 6;

  /// Unambiguous uppercase alphanumeric alphabet — excludes `0 O 1 I`.
  static const String codeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  /// `ZETA-` followed by six chars from [codeAlphabet]. Mirrored verbatim in
  /// firestore.rules (`^ZETA-[A-HJ-NP-Z2-9]{6}$`) — keep the two in sync.
  static final RegExp codePattern = RegExp(r'^ZETA-[A-HJ-NP-Z2-9]{6}$');

  /// Uppercase + trim a user/URL-supplied code, returning null for empty input.
  static String? normalize(String? raw) {
    if (raw == null) return null;
    final s = raw.trim().toUpperCase();
    return s.isEmpty ? null : s;
  }

  static bool isValidCode(String? code) =>
      code != null && codePattern.hasMatch(code);
}
