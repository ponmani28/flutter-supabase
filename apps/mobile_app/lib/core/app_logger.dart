import 'package:flutter/foundation.dart';

class AppLogger {
  static void error(String context, Object error, [StackTrace? stackTrace]) {
    debugPrint('==================== EXCEPTION ====================');
    debugPrint('Context : $context');
    debugPrint('Error   : $error');
    if (stackTrace != null) {
      debugPrint('Stack   : $stackTrace');
    }
    debugPrint('==================================================');
  }
}
