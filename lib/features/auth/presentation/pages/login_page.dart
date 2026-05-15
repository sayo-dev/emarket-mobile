import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../shared/services/navigation_service.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../shared/services/app_globals.dart';
import 'package:dartz/dartz.dart' as dartz;
import '../../../../shared/services/loading_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../data/models/login_request.dart';

class LoginPage extends HookWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final isDark = themeMode == ThemeMode.dark;
    final load = sl<LoadingService>();
    final nav = sl<NavigationService>();

    final textColor = isDark ? AppColors.white : AppColors.accent;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLoading) {
          load.show();
        } else {
          load.hide();
        }

        if (state is AuthAuthenticated) {
          nav.pushReplacementNamed(AppRoute.productList);
        }

        if (state is AuthError) {
          AppSnackbar.error(state.message);
        }
      },
      child: Scaffold(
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
              // SizedBox(height: 12.h),
              // Align(
              //   alignment: Alignment.centerRight,
              //   child: Text(
              //     'Forgot Password?',
              //     style: Inter.w5.copyWith(fontSize: 14.spMin, color: AppColors.primary),
              //   ),
              // ),
              SizedBox(height: 40.h),
              CustomButton(
                text: 'Sign In',
                onPressed: () {
                  context.read<AuthBloc>().add(
                    AuthLoginRequested(
                      LoginRequest(
                        email: emailController.text,
                        password: passwordController.text,
                      ),
                    ),
                  );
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
                  GestureDetector(
                    onTap: () {
                      sl<NavigationService>().pushNamed(AppRoute.register);
                    },
                    child: Text(
                      'Sign Up',
                      style: Inter.w6.copyWith(fontSize: 14.spMin, color: AppColors.primary),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}
