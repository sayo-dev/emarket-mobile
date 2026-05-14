import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../core/widgets/app_loader.dart';
import 'navigation_service.dart';

@lazySingleton
class LoadingService {
  final NavigationService _nav;
  OverlayEntry? _overlayEntry;

  LoadingService(this._nav);

  void show() {
    FocusManager.instance.primaryFocus?.unfocus();
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => Material(
        color: Colors.black.withOpacity(0.5),
        child: const Center(
          child: AppLoader(),
        ),
      ),
    );

    _nav.navigatorKey.currentState?.overlay?.insert(_overlayEntry!);
  }

  void hide() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}
