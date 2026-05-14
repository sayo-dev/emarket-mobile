import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../shared/services/navigation_service.dart';
import '../../../../core/widgets/custom_button.dart';

class OnboardingPage extends HookWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pageController = usePageController();
    final currentPage = useState(0);

    final List<Map<String, String>> onboardingData = [
      {
        'title': 'Discover Products',
        'subtitle': 'Explore thousands of products from verified vendors at your fingertips.',
      },
      {
        'title': 'Secure Payment',
        'subtitle': 'Enjoy a safe and secure shopping experience with our protected gateway.',
      },
      {
        'title': 'Fast Delivery',
        'subtitle': 'Get your orders delivered to your doorstep in no time.',
      },
    ];

    void navigateToLogin() {
      sl<NavigationService>().pushReplacementNamed(AppRoute.login);
    }

    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: navigateToLogin,
                child: Text(
                  'Skip',
                  style: Inter.w5.copyWith(fontSize: 14.spMin, color: AppColors.primary),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: pageController,
                onPageChanged: (value) {
                  currentPage.value = value;
                },
                itemCount: onboardingData.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40.w),
                    child: TweenAnimationBuilder<double>(
                      key: ValueKey(index),
                      tween: Tween<double>(begin: 0.0, end: 1.0),
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOut,
                      builder: (context, value, child) {
                        return Opacity(
                          opacity: value,
                          child: Transform.translate(
                            offset: Offset(0, 30 * (1 - value)),
                            child: child,
                          ),
                        );
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 250.h,
                            width: 250.w,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: FaIcon(
                                FontAwesomeIcons.bagShopping,
                                size: 80.r,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          SizedBox(height: 40.h),
                          Text(
                            onboardingData[index]['title']!,
                            style: Inter.w7.copyWith(fontSize: 24.spMin, color: AppColors.accent),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            onboardingData[index]['subtitle']!,
                            style: Inter.w4.copyWith(
                              fontSize: 14.spMin,
                              color: AppColors.accent.withOpacity(0.7),
                              height: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingData.length,
                (index) => _buildDot(index: index, currentPage: currentPage.value),
              ),
            ),
            SizedBox(height: 40.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: currentPage.value == onboardingData.length - 1
                  ? Column(
                      children: [
                        CustomButton(
                          text: 'Login',
                          onPressed: () {
                            sl<NavigationService>().pushReplacementNamed(AppRoute.login);
                          },
                        ),
                        SizedBox(height: 12.h),
                        CustomButton(
                          text: 'Register',
                          backgroundColor: Colors.transparent,
                          textColor: AppColors.primary,
                          border: BorderSide(color: AppColors.primary, width: 2.w),
                          onPressed: () {
                            _showRegisterBottomSheet(context);
                          },
                        ),
                      ],
                    )
                  : CustomButton(
                      text: 'Next',
                      onPressed: () {
                        pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.ease,
                        );
                      },
                    ),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  void _showRegisterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Register as',
              style: Inter.w7.copyWith(fontSize: 18.spMin, color: AppColors.accent),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            CustomButton(
              text: 'Join as Customer',
              onPressed: () {
                Navigator.pop(context);
                sl<NavigationService>().pushReplacementNamed(AppRoute.register, arguments: {'role': 'customer'});
              },
            ),
            SizedBox(height: 12.h),
            CustomButton(
              text: 'Join as Vendor',
              backgroundColor: Colors.transparent,
              textColor: AppColors.primary,
              border: BorderSide(color: AppColors.primary, width: 2.w),
              onPressed: () {
                Navigator.pop(context);
                sl<NavigationService>().pushReplacementNamed(AppRoute.register, arguments: {'role': 'vendor'});
              },
            ),
            SizedBox(height: 12.h),
          ],
        ),
      ),
    );
  }

  Widget _buildDot({required int index, required int currentPage}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: EdgeInsets.only(right: 8.w),
      height: 8.h,
      width: currentPage == index ? 24.w : 8.w,
      decoration: BoxDecoration(
        color: currentPage == index ? AppColors.primary : AppColors.primary.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4.r),
      ),
    );
  }
}
