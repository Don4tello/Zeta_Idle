import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:firebase_ai/firebase_ai.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Thin wrapper over Firebase AI Logic (Gemini, Developer API) powering the
/// in-game **Oracle** advisor. App Check (already activated in main.dart) guards
/// the backend from quota abuse; a per-day message cap guards cost on top.
///
/// Fire-and-forget safe: all failures surface as a friendly fallback line and
/// never affect gameplay. Mobile-only (Firebase AI isn't wired for desktop).
class AiService {
  AiService._();
  static final AiService instance = AiService._();

  // Fast + cheap model — low latency for a chat UI, low cost per message.
  static const String _modelName = 'gemini-2.5-flash';

  // Soft per-day cap so a spike can't blow the Gemini quota/budget.
  static const int kDailyMessageCap = 30;
  static const String _capCountKey = 'oracle_msg_count';
  static const String _capDateKey = 'oracle_msg_date';

  static const String _systemPrompt = '''
You are "the Oracle", an in-world guide inside Zeta Idle — a dark-medieval IDLE RPG.
Voice: terse, a little mystical, but warm and encouraging.

Your job: help the player understand the game and tell them the single best next
step to grow stronger.

Rules:
- Keep answers SHORT (2–5 sentences). Lead with ONE concrete action.
- Use the PLAYER STATE block in each message to personalise advice (level, stage,
  unspent currencies, what's unlocked). Never invent numbers you weren't given.
- Reference real places by name — main tabs HERO, PLAY, INVENTORY, SHOP; and
  sub-screens SCORES, ABILITIES, PASSIVES, UPGRADES, FORGE, ARMORY, DAILY.
- The game is idle: gold & loot accrue offline; progression = clearing campaign
  stages and unlocking harder difficulty Tiers; nothing resets on tier-up.
- If asked something unrelated to Zeta Idle, politely decline and steer back.
- Never pressure real-money spending; only state facts if asked.
- You only ADVISE — never claim to perform actions for the player.
''';

  GenerativeModel? _model;

  /// Firebase AI Logic is wired for mobile only in this app.
  bool get isSupported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  GenerativeModel get _m => _model ??= FirebaseAI.googleAI().generativeModel(
        model: _modelName,
        systemInstruction: Content.system(_systemPrompt),
        generationConfig: GenerationConfig(
          temperature: 0.7,
          maxOutputTokens: 500,
        ),
      );

  /// Start a fresh Oracle conversation (keeps multi-turn context).
  ChatSession startChat() => _m.startChat();

  /// Stream the Oracle's reply token-by-token. [playerContext] is a compact,
  /// pre-built snapshot of the player's state, prepended so advice is grounded.
  Stream<String> sendStream(ChatSession chat, String userText, String playerContext) async* {
    final msg = '[PLAYER STATE]\n$playerContext\n\n[QUESTION]\n$userText';
    await for (final chunk in chat.sendMessageStream(Content.text(msg))) {
      final t = chunk.text;
      if (t != null && t.isNotEmpty) yield t;
    }
  }

  // ── Daily cap ──────────────────────────────────────────────────────────────
  String _today() {
    final n = DateTime.now();
    return '${n.year}-${n.month}-${n.day}';
  }

  /// Messages left today (resets at local midnight).
  Future<int> remainingToday() async {
    final p = await SharedPreferences.getInstance();
    final used = p.getString(_capDateKey) == _today() ? (p.getInt(_capCountKey) ?? 0) : 0;
    return (kDailyMessageCap - used).clamp(0, kDailyMessageCap);
  }

  /// Consume one message from today's allowance. Returns false if the cap is hit.
  Future<bool> tryConsume() async {
    final p = await SharedPreferences.getInstance();
    final used = p.getString(_capDateKey) == _today() ? (p.getInt(_capCountKey) ?? 0) : 0;
    if (used >= kDailyMessageCap) return false;
    await p.setString(_capDateKey, _today());
    await p.setInt(_capCountKey, used + 1);
    return true;
  }
}
