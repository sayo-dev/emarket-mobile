import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../shared/services/navigation_service.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/custom_button.dart';

class LoginPage extends HookWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final themeMode = useValueListenable(sl<ValueNotifier<ThemeMode>>());
    final isDark = themeMode == ThemeMode.dark;

    final textColor = isDark ? AppColors.white : AppColors.accent;

    return Scaffold(
      // backgroundColor removed to use theme default
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 60.h),
              Text(
                'Welcome Back',
                style: Inter.w7.copyWith(fontSize: 32.spMin, color: textColor),
              ),
              SizedBox(height: 8.h),
              Text(
                'Sign in to continue to E-Market',
                style: Inter.w4.copyWith(fontSize: 16.spMin, color: textColor.withOpacity(0.7)),
              ),
              SizedBox(height: 40.h),
              CustomTextField(
                label: 'Email Address',
                hintText: 'Enter your email',
                icon: FontAwesomeIcons.envelope,
                controller: emailController,
              ),
              SizedBox(height: 20.h),
              CustomTextField(
                label: 'Password',
                hintText: 'Enter your password',
                icon: FontAwesomeIcons.lock,
                isPassword: true,
                controller: passwordController,
              ),
              SizedBox(height: 12.h),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Forgot Password?',
                  style: Inter.w5.copyWith(fontSize: 14.spMin, color: AppColors.primary),
                ),
              ),
              SizedBox(height: 40.h),
              CustomButton(
                text: 'Sign In',
                onPressed: () {
                  sl<NavigationService>().pushReplacementNamed(AppRoute.productList);
                },
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: Inter.w4.copyWith(fontSize: 14.spMin, color: textColor),
                  ),
                  Text(
                    'Sign Up',
                    style: Inter.w6.copyWith(fontSize: 14.spMin, color: AppColors.primary),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
