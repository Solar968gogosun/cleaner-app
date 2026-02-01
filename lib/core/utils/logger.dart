import 'package:flutter/foundation.dart';

class Logger {
  static const String _tag = '潔力士';

  static void d(String message, [String? tag]) {
    _log('DEBUG', tag, message, Colors.blue);
  }

  static void i(String message, [String? tag]) {
    _log('INFO', tag, message, Colors.green);
  }

  static void w(String message, [String? tag]) {
    _log('WARNING', tag, message, Colors.orange);
  }

  static void e(String message, [String? tag]) {
    _log('ERROR', tag, message, Colors.red);
  }

  static void v(String message, [String? tag]) {
    if (kDebugMode) {
      _log('VERBOSE', tag, message, Colors.grey);
    }
  }

  static void _log(
    String level,
    String? tag,
    String message,
    Color color,
  ) {
    final tagStr = tag != null ? '[$tag]' : '';
    final logMessage = '[$level] $tagStr $message';

    if (kDebugMode) {
      print('$_tag $logMessage');
    }
  }

  static void network(String method, String url, [dynamic data]) {
    if (kDebugMode) {
      print('[$_tag] ───── NETWORK ─────');
      print('[$_tag] $method $url');
      if (data != null) {
        print('[$_tag] Payload: $data');
      }
      print('[$_tag] ───────────────────');
    }
  }

  static void response(String url, dynamic response) {
    if (kDebugMode) {
      print('[$_tag] ─── RESPONSE ───');
      print('[$_tag] URL: $url');
      print('[$_tag] Response: $response');
      print('[$_tag] ─────────────────');
    }
  }
}
