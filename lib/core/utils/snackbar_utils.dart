import 'package:flutter/material.dart';
import '../theme/theme.dart';
import '../../shared/services/navigation_service.dart';
import '../di/injection.dart';
import '../widgets/custom_animated_snackbar.dart';

class AppSnackbar {
  static OverlayEntry? _currentEntry;

  static void _show({
    required String title,
    required String message,
    required IconData icon,
    Color color = AppColors.primary,
  }) {
    final navState = sl<NavigationService>().navigatorKey.currentState;
    final overlayState = navState?.overlay;

    if (overlayState == null) return;

    if (_currentEntry != null && _currentEntry!.mounted) {
      _currentEntry!.remove();
      _currentEntry = null;
    }

    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => CustomAnimatedSnackbar(
        title: title,
        message: message,
        icon: icon,
        color: color,
        onDismiss: () {
          if (overlayEntry.mounted) {
            overlayEntry.remove();
            if (_currentEntry == overlayEntry) {
              _currentEntry = null;
            }
          }
        },
      ),
    );

    _currentEntry = overlayEntry;
    overlayState.insert(overlayEntry);
  }

  static void success(String message, {String title = 'Success'}) {
    _show(
      title: title,
      message: message,
      icon: Icons.check_circle_rounded,
      color: Colors.green, // Fallback if successBrand not defined
    );
  }

  static void error(String message, {String title = 'Error'}) {
    _show(
      title: title,
      message: message,
      icon: Icons.error_rounded,
      color: Colors.red, // Fallback if errorBrand not defined
    );
  }

  static void info(String message, {String title = 'Info'}) {
    _show(
      title: title,
      message: message,
      icon: Icons.info_rounded,
      color: Colors.blue, // Fallback if blue50 not defined
    );
  }
}
