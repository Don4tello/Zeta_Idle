import 'package:flutter/material.dart';
import 'package:firebase_ai/firebase_ai.dart';
import '../services/ai_service.dart';
import '../services/game_state.dart';
import '../theme/app_theme.dart';

/// The Oracle — an in-game Gemini-powered advisor (Firebase AI Logic). Asks the
/// player's live state and gives one concrete next step. Fully optional and
/// non-blocking: any failure degrades to a friendly fallback line.
class OracleScreen extends StatefulWidget {
  const OracleScreen({super.key});
  @override
  State<OracleScreen> createState() => _OracleScreenState();
}

class _Msg {
  _Msg(this.text, {required this.fromOracle});
  String text;
  final bool fromOracle;
}

class _OracleScreenState extends State<OracleScreen> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final List<_Msg> _messages = [];
  ChatSession? _chat;
  bool _busy = false;
  int _remaining = AiService.kDailyMessageCap;

  static const _suggestions = [
    'What should I do next?',
    'How do I get stronger?',
    'Where do I spend my gold?',
  ];

  @override
  void initState() {
    super.initState();
    if (AiService.instance.isSupported) {
      _chat = AiService.instance.startChat();
      AiService.instance.remainingToday().then((r) {
        if (mounted) setState(() => _remaining = r);
      });
    }
    _messages.add(_Msg(
      'The threads of fate are tangled, traveller. Ask, and I will point the way.',
      fromOracle: true,
    ));
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(_scroll.position.maxScrollExtent,
            duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      }
    });
  }

  Future<void> _send(String text) async {
    text = text.trim();
    if (text.isEmpty || _busy || _chat == null) return;
    final game = GameStateProvider.of(context);

    if (!await AiService.instance.tryConsume()) {
      setState(() => _messages.add(_Msg(
          'My visions dim for today — return tomorrow and I shall see further.',
          fromOracle: true)));
      _scrollToEnd();
      return;
    }

    final oracleMsg = _Msg('', fromOracle: true);
    setState(() {
      _messages.add(_Msg(text, fromOracle: false));
      _messages.add(oracleMsg);
      _busy = true;
      _input.clear();
    });
    _scrollToEnd();

    try {
      final ctx = _buildContext(game);
      await for (final chunk in AiService.instance.sendStream(_chat!, text, ctx)) {
        if (!mounted) return;
        setState(() => oracleMsg.text += chunk);
        _scrollToEnd();
      }
      if (oracleMsg.text.trim().isEmpty) {
        oracleMsg.text = 'The vision clouds over. Ask me again, traveller.';
      }
    } catch (e) {
      // TEMP: surface the real error while we verify the Firebase AI Logic setup.
      oracleMsg.text = 'The aether resists me just now — try again in a moment.\n\n[debug] $e';
    } finally {
      final r = await AiService.instance.remainingToday();
      if (mounted) setState(() { _busy = false; _remaining = r; });
    }
  }

  /// Compact live snapshot of the player, grounding the Oracle's advice.
  String _buildContext(GameState g) {
    final b = StringBuffer();
    b.writeln('Class: ${g.hero.heroClass.displayName}, Level ${g.hero.level}');
    b.writeln('Campaign: Stage ${g.campaignStageIndex + 1}, difficulty Tier ${g.prestigeLevel} '
        '(highest unlocked Tier ${g.highestUnlockedTier})');
    b.writeln('Currencies: ${g.gold} gold, ${g.shards} shards, ${g.essence} essence, '
        '${g.zcoins} ZCoins, ${g.mythril} mythril');
    final now = <String>[];
    if (g.hasAffordableAbilityScore) now.add('an Ability Score upgrade (HERO→SCORES)');
    if (g.hasAffordableAbilityUpgrade) now.add('an Ability upgrade (HERO→ABILITIES)');
    if (g.hasAffordablePassiveNode) now.add('a Passive node (HERO→PASSIVES)');
    if (g.hasClaimableDaily) now.add('a Daily reward to claim (DAILY)');
    if (g.hasClaimableWeekly) now.add('a Weekly reward to claim');
    b.writeln(now.isEmpty
        ? 'Nothing cheap to buy or claim right now.'
        : 'Affordable/ready now: ${now.join('; ')}.');
    b.writeln('Bounties unlocked: ${g.bossBountiesUnlocked ? 'yes' : 'no (unlock at Stage 20)'}. '
        'Auto-Campaign available: ${g.canAutoCampaign ? 'yes' : 'no (Stage 5)'}.');
    return b.toString();
  }

  @override
  Widget build(BuildContext context) {
    final supported = AiService.instance.isSupported;
    return Scaffold(
      backgroundColor: const Color(0xFF14130E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF221E16),
        title: Row(children: [
          const Icon(Icons.auto_awesome, color: Color(0xFFbf9cff), size: 18),
          const SizedBox(width: 8),
          Text('THE ORACLE',
              style: AppTheme.pixelHeading(fontSize: 14, letterSpacing: 2, color: AppTheme.accentGold)),
        ]),
        actions: [
          if (supported)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                child: Text('$_remaining left',
                    style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
              ),
            ),
        ],
      ),
      body: !supported
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text('The Oracle slumbers on this device — seek her on mobile.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.textMuted, height: 1.5)),
              ),
            )
          : Column(children: [
              Expanded(
                child: ListView.builder(
                  controller: _scroll,
                  padding: const EdgeInsets.all(12),
                  itemCount: _messages.length,
                  itemBuilder: (_, i) => _bubble(_messages[i]),
                ),
              ),
              if (_messages.length <= 1) _suggestionChips(),
              _inputBar(),
            ]),
    );
  }

  Widget _suggestionChips() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            for (final s in _suggestions)
              ActionChip(
                label: Text(s, style: const TextStyle(fontSize: 12, color: Colors.white)),
                backgroundColor: const Color(0xFF2A2518),
                side: BorderSide(color: AppTheme.accentGold.withValues(alpha: 0.4)),
                onPressed: _busy ? null : () => _send(s),
              ),
          ],
        ),
      );

  Widget _bubble(_Msg m) {
    final oracle = m.fromOracle;
    return Align(
      alignment: oracle ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.8),
        decoration: BoxDecoration(
          color: oracle ? const Color(0xFF241F30) : const Color(0xFF2A2518),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: oracle
                  ? const Color(0xFFbf9cff).withValues(alpha: 0.35)
                  : AppTheme.accentGold.withValues(alpha: 0.3)),
        ),
        child: Text(
          m.text.isEmpty ? '…' : m.text,
          style: TextStyle(
              color: oracle ? const Color(0xFFE6DEF7) : Colors.white, height: 1.35, fontSize: 14),
        ),
      ),
    );
  }

  Widget _inputBar() => SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(10, 6, 10, 8),
          color: const Color(0xFF1B1812),
          child: Row(children: [
            Expanded(
              child: TextField(
                controller: _input,
                enabled: !_busy,
                minLines: 1,
                maxLines: 4,
                textInputAction: TextInputAction.send,
                onSubmitted: _send,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  hintText: 'Ask the Oracle…',
                  hintStyle: const TextStyle(color: AppTheme.textMuted),
                  filled: true,
                  fillColor: const Color(0xFF2A2518),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22), borderSide: BorderSide.none),
                ),
              ),
            ),
            const SizedBox(width: 8),
            _busy
                ? const Padding(
                    padding: EdgeInsets.all(10),
                    child: SizedBox(
                        width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)),
                  )
                : IconButton(
                    icon: const Icon(Icons.send, color: Color(0xFFbf9cff)),
                    onPressed: () => _send(_input.text),
                  ),
          ]),
        ),
      );
}
