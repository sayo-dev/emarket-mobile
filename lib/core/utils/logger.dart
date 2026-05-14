import 'package:flutter/foundation.dart';

class Console {
  static void log(String tag, String message, {Object? error}) {
    if (kDebugMode) {
      print('[$tag] $message');
      if (error != null) {
        print('[$tag] Error: $error');
      }
    }
  }
}
