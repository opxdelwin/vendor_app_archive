import 'package:flutter/foundation.dart';

class Logger {
  static void _printWarning(dynamic text) {
    if (kDebugMode) {
      print('\x1B[33m$text\x1B[0m');
    }
  }

  static void _printError(dynamic text) {
    if (kDebugMode) {
      print('\x1B[31m$text\x1B[0m');
    }
  }

  static void _printInfo(dynamic text) {
    if (kDebugMode) {
      print(text);
    }
  }

  static i(dynamic log) {
    _printInfo(log);
  }

  static e(dynamic log) {
    _printError(log);
  }

  static w(dynamic log) {
    _printWarning(log);
  }
}
