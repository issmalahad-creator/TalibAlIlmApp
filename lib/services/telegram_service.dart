import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/app_config.dart';

class TelegramService {
  /// Whether this build has a real bot token and at least one real chat id.
  /// Builds made from `app_config.example.dart` (CI, every downloadable APK)
  /// carry `REPLACE_WITH_…` placeholders, so sending can never work there
  /// (FIX_PLAN STR-P3).
  static bool get configured => isTelegramConfigured(AppConfig.telegramBotToken, AppConfig.telegramChatIds);

  /// Sends [text] to every configured admin chat. Returns true only if
  /// every recipient succeeded. Returns false at once on a build without a
  /// real bot ([configured] is false).
  Future<bool> sendToAllAdmins(String text) async {
    if (!configured) return false;
    var allOk = true;
    for (final chatId in AppConfig.telegramChatIds) {
      final ok = await _send(chatId, text);
      if (!ok) allOk = false;
    }
    return allOk;
  }

  Future<bool> _send(String chatId, String text) async {
    final uri = Uri.https(
      'api.telegram.org',
      '/bot${AppConfig.telegramBotToken}/sendMessage',
    );
    try {
      final resp = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'chat_id': chatId, 'text': text}),
          )
          .timeout(const Duration(seconds: 15));
      return resp.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}

bool _isPlaceholder(String v) {
  final t = v.trim();
  return t.isEmpty || t.startsWith('REPLACE_WITH');
}

/// Pure check behind [TelegramService.configured]: a bot token looks like
/// `123456:ABC…` and at least one chat id is filled in.
bool isTelegramConfigured(String botToken, List<String> chatIds) {
  if (_isPlaceholder(botToken) || !botToken.contains(':')) return false;
  return chatIds.any((id) => !_isPlaceholder(id));
}
