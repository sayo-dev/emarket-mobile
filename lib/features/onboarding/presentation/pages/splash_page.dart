import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../shared/services/navigation_service.dart';

class SplashPage extends HookWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final displayText = useState("");
    const fullText = "Elegant Shopping Experience";

    useEffect(() {
      int index = 0;
      final timer = Timer.periodic(const Duration(milliseconds: 80), (timer) {
        if (index < fullText.length) {
          displayText.value = fullText.substring(0, index + 1);
          index++;
        } else {
          timer.cancel();
          // Navigate when done
          Future.delayed(const Duration(milliseconds: 1000), () {
            sl<NavigationService>().pushReplacementNamed(AppRoute.onboarding);
          });
        }
      });
      return timer.cancel; // Cleanup on dispose
    }, []);

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder<double>(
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
            SizedBox(height: 12.h),
            SizedBox(
              height: 20.h, // Fixed height to prevent layout shifts
              child: Text(
                displayText.value,
                style: Inter.w4.copyWith(
                  fontSize: 14.spMin,
                  color: AppColors.white.withOpacity(0.8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
