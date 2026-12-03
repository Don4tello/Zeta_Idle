import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/cloud_save_repository.dart';
import '../services/game_state.dart';
import '../theme/app_theme.dart';

/// Runs the full cross-play Google sign-in flow: links the anonymous account
/// when possible, and when it switches to a pre-existing account resolves the
/// local-vs-cloud save (auto, or via the Save Conflict dialog). Returns true if
/// the player ended up signed in.
Future<bool> runCrossPlaySignIn(BuildContext context, GameState game) async {
  final result = await game.authService.signInWithGoogleCrossPlay();
  if (!result.ok) {
    if (context.mounted && result.outcome == GoogleSignInOutcome.failed) {
      _toast(context, result.message ?? 'Sign-in failed. Please try again.');
    }
    return false;
  }

  await game.authService.ensureWebPersistence();

  if (result.outcome == GoogleSignInOutcome.switchedToExisting ||
      result.possibleConflict) {
    // Signed into a pre-existing account — reconcile saves.
    final eval = await game.evaluateCloudConflict();
    switch (eval.decision) {
      case SaveConflictResolution.useCloud:
        if (eval.cloud != null) await game.applyCloudSave(eval.cloud!);
      case SaveConflictResolution.useLocal:
        await game.pushCrossPlaySave(force: true);
      case SaveConflictResolution.none:
        await game.pushCrossPlaySave();
      case SaveConflictResolution.prompt:
        if (!context.mounted) break;
        final loadCloud = await showSaveConflictDialog(context, game, eval.cloud);
        if (loadCloud == null) break; // dismissed → leave as-is
        if (loadCloud) {
          if (eval.cloud != null) await game.applyCloudSave(eval.cloud!);
        } else {
          await game.pushCrossPlaySave(force: true);
        }
    }
  } else {
    // Linked the anonymous account — same uid, just push the current save up.
    await game.pushCrossPlaySave();
  }

  game.startCloudWatch();
  await game.claimPendingZCoins();
  if (context.mounted) _toast(context, 'Cross-Play enabled — progress now syncs.');
  return true;
}

void _toast(BuildContext context, String msg) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(msg),
    behavior: SnackBarBehavior.floating,
    backgroundColor: const Color(0xFF231F1B),
  ));
}

/// Dark-medieval Save Conflict dialog. Returns true for "Load Cloud Save",
/// false for "Overwrite Cloud with Local", or null if dismissed.
Future<bool?> showSaveConflictDialog(
    BuildContext context, GameState game, CloudSave? cloud) {
  final local = _summaryLine(
    level: game.hero.level,
    tier: game.highestUnlockedTier,
    stage: game.campaignStageIndex,
    zcoins: game.zcoins,
  );
  final cloudSummary = cloud?.progressionSummary;
  final cloudLine = cloudSummary == null
      ? 'No readable cloud progression.'
      : _summaryLine(
          level: (cloudSummary['level'] as num?)?.toInt() ?? 0,
          tier: (cloudSummary['highestUnlockedTier'] as num?)?.toInt() ?? 0,
          stage: (cloudSummary['campaignStageIndex'] as num?)?.toInt() ?? 0,
          zcoins: (cloudSummary['zcoins'] as num?)?.toInt() ?? 0,
        );

  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      backgroundColor: const Color(0xFF231F1B),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
        side: const BorderSide(color: AppTheme.accentGold, width: 1.5),
      ),
      title: Text('TWO SAVES FOUND',
          style: AppTheme.pixelHeading(fontSize: 16, letterSpacing: 1.5)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'This account already has cloud progress that differs from your '
            'progress on this device. Which do you want to keep?',
            style: TextStyle(color: AppTheme.textMuted, fontSize: 14, height: 1.4),
          ),
          const SizedBox(height: 16),
          _ConflictRow(label: 'ON THIS DEVICE', line: local, color: AppTheme.accentGoldBright),
          const SizedBox(height: 10),
          _ConflictRow(label: 'IN THE CLOUD', line: cloudLine, color: const Color(0xFF66aaff)),
        ],
      ),
      actionsOverflowButtonSpacing: 8,
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('OVERWRITE CLOUD\nWITH LOCAL',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(ctx, true),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.accentGold,
            foregroundColor: AppTheme.darkBg,
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          ),
          child: Text('LOAD CLOUD SAVE',
              style: AppTheme.pixelHeading(fontSize: 13, color: AppTheme.darkBg)),
        ),
      ],
    ),
  );
}

String _summaryLine({
  required int level,
  required int tier,
  required int stage,
  required int zcoins,
}) =>
    'Lv $level  •  Tier $tier  •  Stage $stage  •  $zcoins ZCoins';

class _ConflictRow extends StatelessWidget {
  const _ConflictRow({required this.label, required this.line, required this.color});
  final String label;
  final String line;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1A17),
        border: Border.all(color: AppTheme.cardBorder),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: AppTheme.pixelHeading(fontSize: 11, color: color, letterSpacing: 1.5)),
        const SizedBox(height: 4),
        Text(line, style: const TextStyle(color: AppTheme.textLight, fontSize: 14)),
      ]),
    );
  }
}

/// Cross-Play / Cloud Account card for Settings or the Hub.
class CrossPlayCard extends StatefulWidget {
  const CrossPlayCard({super.key});

  @override
  State<CrossPlayCard> createState() => _CrossPlayCardState();
}

class _CrossPlayCardState extends State<CrossPlayCard> {
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final game = GameStateProvider.of(context);
    final signedIn = game.authService.isGoogleSignedIn;

    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF231F1B),
        border: Border.all(color: AppTheme.accentGold.withValues(alpha: 0.5)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.sync, color: AppTheme.accentGold, size: 20),
          const SizedBox(width: 8),
          Text('CROSS-PLAY',
              style: AppTheme.pixelHeading(fontSize: 13, letterSpacing: 2)),
        ]),
        const SizedBox(height: 8),
        if (!signedIn) ..._signedOut(game) else ..._signedIn(game),
      ]),
    );
  }

  List<Widget> _signedOut(GameState game) => [
        const Text(
          'Sign in with Google to enable Cross-Play. Your progress syncs between '
          'Android and the web — pick up right where you left off on any device.',
          style: TextStyle(color: AppTheme.textMuted, fontSize: 13, height: 1.4),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _busy ? null : () => _run(game),
            icon: _busy
                ? const SizedBox(
                    width: 16, height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.darkBg))
                : const Text('G',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4285F4))),
            label: const Text('Sign in with Google to enable Cross-Play'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accentGold,
              foregroundColor: AppTheme.darkBg,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
          ),
        ),
      ];

  List<Widget> _signedIn(GameState game) {
    final last = game.lastCrossPlaySyncAt;
    final lastLabel = last == null
        ? 'Not synced yet'
        : 'Last synced ${_ago(last)}';
    return [
      Text(game.authService.userDisplayName ?? 'Signed in',
          style: const TextStyle(color: AppTheme.textLight, fontSize: 15, fontWeight: FontWeight.bold)),
      if (game.authService.userEmail != null)
        Text(game.authService.userEmail!,
            style: const TextStyle(color: AppTheme.textMuted, fontSize: 12)),
      const SizedBox(height: 4),
      Text(lastLabel, style: const TextStyle(color: AppTheme.textDisabled, fontSize: 12)),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _busy ? null : () => _forceSync(game),
            icon: const Icon(Icons.cloud_upload, size: 18),
            label: const Text('Force Sync Now'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTheme.accentGold,
              side: const BorderSide(color: AppTheme.accentGold),
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
          ),
        ),
        const SizedBox(width: 8),
        TextButton(
          onPressed: _busy ? null : () => _signOut(game),
          child: const Text('Sign Out', style: TextStyle(color: AppTheme.textMuted)),
        ),
      ]),
    ];
  }

  Future<void> _run(GameState game) async {
    setState(() => _busy = true);
    await runCrossPlaySignIn(context, game);
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _forceSync(GameState game) async {
    setState(() => _busy = true);
    final res = await game.forceSyncNow();
    if (!mounted) return;
    setState(() => _busy = false);
    _toast(context, res?.ok == true ? 'Synced to cloud.' : 'Sync failed — will retry.');
  }

  Future<void> _signOut(GameState game) async {
    game.stopCloudWatch();
    await game.authService.signOut();
    if (mounted) setState(() {});
  }

  static String _ago(DateTime t) {
    final d = DateTime.now().difference(t);
    if (d.inMinutes < 1) return 'just now';
    if (d.inHours < 1) return '${d.inMinutes}m ago';
    if (d.inDays < 1) return '${d.inHours}h ago';
    return '${d.inDays}d ago';
  }
}
