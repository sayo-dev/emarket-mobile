import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';

import '../theme/theme.dart';

class AppRefresher extends HookWidget {
  final Widget child;
  final Future<void> Function() onRefresh;

  const AppRefresher({
    super.key,
    required this.child,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return CustomRefreshIndicator(
      onRefresh: onRefresh,
      offsetToArmed: 80.h,
      onStateChanged: (change) {
        if (change.didChange(to: IndicatorState.armed)) {
          HapticFeedback.lightImpact();
        }
      },
      builder: (context, child, controller) {
        return Stack(
          children: [
            AnimatedBuilder(
              animation: controller,
              builder: (context, _) {
                final double value = controller.value.clamp(0.0, 1.0);
                final bool isRefreshing = controller.isLoading;

                return Container(
                  height: 100.h * controller.value,
                  width: double.infinity,
                  alignment: Alignment.center,
                  child: Opacity(
                    opacity: value,
                    child: Transform.scale(
                      scale: 0.5 + (value * 0.5),
                      child: CupertinoActivityIndicator(
                        radius: 12.r,
                        color: AppColors.primary,
                        animating: isRefreshing || controller.value > 0.9,
                      ),
                    ),
                  ),
                );
              },
            ),
            AnimatedBuilder(
              animation: controller,
              builder: (context, _) {
                return Transform.translate(
                  offset: Offset(0, 100.h * controller.value),
                  child: child,
                );
              },
            ),
          ],
        );
      },
      child: child,
    );
  }
}
