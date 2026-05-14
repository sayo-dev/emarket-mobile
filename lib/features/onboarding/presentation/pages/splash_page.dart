import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../shared/services/navigation_service.dart';
import '../../../../shared/services/app_globals.dart';

class SplashPage extends HookWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final displayText = useState("");
    const fullText = "Elegant Shopping Experience";

    useEffect(() {
      int index = 0;
      final timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
        if (index < fullText.length) {
          displayText.value = fullText.substring(0, index + 1);
          index++;
        } else {
          timer.cancel();

          Future.delayed(const Duration(milliseconds: 1000), () {
            final globals = sl<AppGlobals>();
            if (globals.isAuthenticated) {
              sl<NavigationService>().pushReplacementNamed(AppRoute.productList);
            } else {
              sl<NavigationService>().pushReplacementNamed(AppRoute.onboarding);
            }
          });
        }
      });
      return timer.cancel;
    }, []);

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 1000),
              curve: Curves.easeOut,
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.scale(
                    scale: 0.9 + (0.1 * value),
                    child: child,
                  ),
                );
              },
              child: Text(
                'E-MARKET',
                style: Inter.w7.copyWith(
                  fontSize: 40.spMin,
                  color: AppColors.white,
                  letterSpacing: 4,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 60.h,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                height: 20.h,
                child: Text(
                  displayText.value,
                  style: Inter.w4.copyWith(
                    fontSize: 14.spMin,
                    color: AppColors.white.withOpacity(0.8),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
