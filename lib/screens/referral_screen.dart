import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:share_plus/share_plus.dart';

import '../services/game_state.dart';
import '../services/referral_config.dart';
import '../services/referral_service.dart';
import '../theme/app_theme.dart';

/// Opens the "Invite Friends" referral modal — a themed bottom sheet matching
/// the dark-medieval UI. Android-only; a no-op elsewhere.
Future<void> showReferralSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _ReferralSheet(),
  );
}

class _ReferralSheet extends StatefulWidget {
  const _ReferralSheet();

  @override
  State<_ReferralSheet> createState() => _ReferralSheetState();
}

class _ReferralSheetState extends State<_ReferralSheet> {
  final TextEditingController _codeCtrl = TextEditingController();
  ReferralStatus? _status;
  bool _loading = true;
  bool _applying = false;
  String? _msg;
  bool _msgOk = false;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  @override
  void dispose() {
    _codeCtrl.dispose();
    super.dispose();
  }

  ReferralService? get _svc => GameStateProvider.of(context).referralService;

  Future<void> _refresh() async {
    final svc = _svc;
    if (svc == null) {
      setState(() => _loading = false);
      return;
    }
    final status = await svc.fetchStatus();
    if (mounted) setState(() { _status = status; _loading = false; });
  }

  Future<void> _share() async {
    final svc = _svc;
    if (svc == null) return;
    final link = await svc.shareLink();
    final code = svc.myCode ?? '';
    await Share.share(
      'Join me in Zeta Idle! Use my code $code and we both earn ZCoins.\n$link',
      subject: 'Zeta Idle referral',
    );
  }

  Future<void> _copyCode() async {
    final code = _svc?.myCode;
    if (code == null) return;
    await Clipboard.setData(ClipboardData(text: code));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Code copied'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ));
    }
  }

  Future<void> _apply() async {
    final game = GameStateProvider.of(context);
    setState(() { _applying = true; _msg = null; });
    final res = await game.redeemReferralCode(_codeCtrl.text);
    if (!mounted) return;
    setState(() {
      _applying = false;
      _msgOk = res.ok;
      _msg = res.ok
          ? 'Code accepted! +${ReferralConfig.inviteeWelcomeBonus} ZCoins. '
              'Clear Tier 0 so your friend is rewarded too.'
          : (res.message ?? 'Could not apply that code.');
    });
    if (res.ok) {
      _codeCtrl.clear();
      game.audioService.playClaim();
      await _refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    final game = GameStateProvider.of(context);
    final svc = _svc;
    final inset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: inset),
      child: Container(
        decoration: const BoxDecoration(
          color: AppTheme.panelBg,
          border: Border(top: BorderSide(color: AppTheme.accentGold, width: 2)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40, height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    color: AppTheme.cardBorder,
                  ),
                ),
                Row(children: [
                  const Icon(Icons.groups, color: AppTheme.accentGold, size: 24),
                  const SizedBox(width: 10),
                  Text('INVITE FRIENDS',
                      style: AppTheme.pixelHeading(fontSize: 18, letterSpacing: 2)),
                ]),
                const SizedBox(height: 10),
                Text(
                  'Earn ${ReferralConfig.inviterRewardPerReferral} ZCoins for each '
                  'friend who joins and clears Tier 0 — up to '
                  '${ReferralConfig.maxRewardedReferrals} friends '
                  '(${ReferralConfig.maxInviterReward} ZCoins total). '
                  'New players who use a code get '
                  '${ReferralConfig.inviteeWelcomeBonus} ZCoins to start.',
                  style: const TextStyle(
                      color: AppTheme.textMuted, fontSize: 14, height: 1.4),
                ),
                const SizedBox(height: 18),

                if (svc == null)
                  const _InfoBox(
                      text: 'Referrals are only available on Android.')
                else if (_loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                        child: CircularProgressIndicator(
                            color: AppTheme.accentGold)),
                  )
                else ...[
                  _buildCodeCard(svc),
                  const SizedBox(height: 16),
                  _buildProgress(),
                  const SizedBox(height: 16),
                  if (!svc.hasRedeemed) _buildRedeemBox(game),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCodeCard(ReferralService svc) {
    final code = svc.myCode ?? '— — — — — —';
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF231F1B),
        border: Border.all(color: AppTheme.cardBorder),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('YOUR CODE',
            style: AppTheme.pixelHeading(
                fontSize: 11, color: AppTheme.textMuted, letterSpacing: 2)),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(
            child: Text(code,
                style: AppTheme.pixelHeading(
                    fontSize: 24,
                    color: AppTheme.accentGoldBright,
                    letterSpacing: 3)),
          ),
          IconButton(
            tooltip: 'Copy',
            onPressed: svc.myCode == null ? null : _copyCode,
            icon: const Icon(Icons.copy, color: AppTheme.accentGold, size: 22),
          ),
        ]),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: svc.myCode == null ? null : _share,
            icon: const Icon(Icons.share, size: 20),
            label: Text('SHARE INVITE',
                style: AppTheme.pixelHeading(
                    fontSize: 14, color: AppTheme.darkBg)),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accentGold,
              foregroundColor: AppTheme.darkBg,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _buildProgress() {
    final s = _status;
    final rewarded = s?.rewardedCount ?? 0;
    final qualified = s?.qualifiedCount ?? 0;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text('FRIENDS REWARDED',
            style: AppTheme.pixelHeading(
                fontSize: 12, color: AppTheme.textMuted, letterSpacing: 1.5)),
        Text('$rewarded / ${ReferralConfig.maxRewardedReferrals}',
            style: AppTheme.pixelHeading(
                fontSize: 14, color: AppTheme.accentGoldBright)),
      ]),
      const SizedBox(height: 8),
      Row(
        children: List.generate(ReferralConfig.maxRewardedReferrals, (i) {
          final filled = i < rewarded;
          return Expanded(
            child: Container(
              height: 10,
              margin: EdgeInsets.only(
                  right: i == ReferralConfig.maxRewardedReferrals - 1 ? 0 : 6),
              decoration: BoxDecoration(
                color: filled ? AppTheme.accentGold : const Color(0xFF2E2A26),
                border: Border.all(color: AppTheme.cardBorder),
              ),
            ),
          );
        }),
      ),
      if (qualified > rewarded) ...[
        const SizedBox(height: 6),
        Text('Crediting $qualified qualified friend(s)…',
            style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
      ],
    ]);
  }

  Widget _buildRedeemBox(GameState game) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF231F1B),
        border: Border.all(color: AppTheme.cardBorder),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('HAVE A CODE?',
            style: AppTheme.pixelHeading(
                fontSize: 12, color: AppTheme.textMuted, letterSpacing: 1.5)),
        const SizedBox(height: 4),
        Text(
          'Enter a friend\'s code in your first 24 hours for '
          '${ReferralConfig.inviteeWelcomeBonus} ZCoins.',
          style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
        ),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(
            child: TextField(
              controller: _codeCtrl,
              textCapitalization: TextCapitalization.characters,
              enabled: !_applying,
              style: const TextStyle(
                  color: AppTheme.textLight, fontSize: 15, letterSpacing: 2),
              decoration: const InputDecoration(
                hintText: 'ZETA-XXXXXX',
                hintStyle:
                    TextStyle(color: AppTheme.textDisabled, letterSpacing: 2),
                isDense: true,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppTheme.cardBorder)),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: AppTheme.accentGold)),
              ),
              onSubmitted: (_) => _applying ? null : _apply(),
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: _applying ? null : _apply,
            style: TextButton.styleFrom(
              foregroundColor: AppTheme.darkBg,
              backgroundColor: AppTheme.accentGold,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              shape:
                  const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            child: _applying
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: AppTheme.darkBg))
                : Text('APPLY',
                    style: AppTheme.pixelHeading(
                        fontSize: 13, color: AppTheme.darkBg)),
          ),
        ]),
        if (_msg != null) ...[
          const SizedBox(height: 8),
          Text(_msg!,
              style: TextStyle(
                  fontSize: 12,
                  color: _msgOk
                      ? const Color(0xFF55cc66)
                      : const Color(0xFFcc5544),
                  fontWeight: FontWeight.bold)),
        ],
      ]),
    );
  }
}

class _InfoBox extends StatelessWidget {
  const _InfoBox({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF231F1B),
        border: Border.all(color: AppTheme.cardBorder),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(text,
          style: const TextStyle(color: AppTheme.textMuted, fontSize: 14)),
    );
  }
}
