import 'package:flutter/foundation.dart';

/// 轻量日志工具，Release 环境不输出。
class Logger {
  Logger._();

  static void info(String message) {
    if (kDebugMode) debugPrint('[INFO] $message');
  }

  static void warning(String message) {
    if (kDebugMode) debugPrint('[WARN] $message');
  }

  static void error(Object error, [StackTrace? stackTrace]) {
    if (kDebugMode) debugPrint('[ERROR] $error\n$stackTrace');
  }
}
