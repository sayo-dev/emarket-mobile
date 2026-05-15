import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pinput/pinput.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../shared/services/app_globals.dart';
import '../../../../shared/services/navigation_service.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../shared/services/loading_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../../../../core/utils/snackbar_utils.dart';

class VerifyOtpPage extends HookWidget {
  const VerifyOtpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final email = args?['email'] ?? '';

    final otpController = useTextEditingController();
    final countdown = useState<int>(0);
    final timerRef = useRef<Timer?>(null);

    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final isDark = themeMode == ThemeMode.dark;
    final load = sl<LoadingService>();

    final textColor = isDark ? AppColors.white : AppColors.accent;

    void startTimer() {
      countdown.value = 60; // 60 seconds countdown
      timerRef.value?.cancel();
      timerRef.value = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (countdown.value > 0) {
          countdown.value--;
        } else {
          timer.cancel();
        }
      });
    }

    useEffect(() {
      return () {
        timerRef.value?.cancel();
      };
    }, const []);

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLoading) {
          load.show();
        } else {
          load.hide();
        }

        if (state is AuthOtpVerificationSuccess) {
          AppSnackbar.success(state.message);
          sl<NavigationService>().pushNamedAndRemoveUntil(AppRoute.login);
        }

        if (state is AuthOtpResendSuccess) {
          AppSnackbar.success(state.message);
          startTimer(); // Start countdown when OTP is resent
        }

        if (state is AuthError) {
          AppSnackbar.error(state.message);
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          forceMaterialTransparency: true,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
          leading: Navigator.canPop(context)
              ? IconButton(
                  icon: Icon(Icons.arrow_back, color: textColor),
                  onPressed: () => Navigator.pop(context),
                )
              : null,
          title: Text(
            'Verify OTP',
            style: Inter.w7.copyWith(fontSize: 20.spMin, color: textColor),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter Verification Code',
                style: Inter.w7.copyWith(fontSize: 24.spMin, color: textColor),
              ),
              SizedBox(height: 8.h),
              Text(
                'We have sent a 6-digit OTP to $email',
                style: Inter.w4.copyWith(
                  fontSize: 14.spMin,
                  color: textColor.withOpacity(0.6),
                ),
              ),
              SizedBox(height: 32.h),
              Center(
                child: Pinput(
                  length: 6,
                  controller: otpController,
                  defaultPinTheme: PinTheme(
                    width: 45.w,
                    height: 45.h,
                    textStyle: Inter.w6.copyWith(fontSize: 18.spMin, color: textColor),
                    decoration: BoxDecoration(
                      border: Border.all(color: textColor.withOpacity(0.3)),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  focusedPinTheme: PinTheme(
                    width: 45.w,
                    height: 45.h,
                    textStyle: Inter.w6.copyWith(fontSize: 18.spMin, color: textColor),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.primary),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40.h),
              CustomButton(
                text: 'Verify',
                onPressed: () {
                  if (otpController.text.isEmpty) {
                    AppSnackbar.error('OTP is required');
                    return;
                  }
                  if (otpController.text.length < 6) {
                    AppSnackbar.error('Please enter all 6 digits');
                    return;
                  }
                  context.read<AuthBloc>().add(
                        AuthVerifyOtpRequested(email, otpController.text),
                      );
                },
              ),
              SizedBox(height: 20.h),
              Center(
                child: TextButton(
                  onPressed: countdown.value > 0
                      ? null
                      : () {
                          context.read<AuthBloc>().add(
                                AuthResendOtpRequested(email),
                              );
                        },
                  child: Text(
                    countdown.value > 0
                        ? 'Resend OTP (${countdown.value}s)'
                        : 'Resend OTP',
                    style: Inter.w6.copyWith(
                      fontSize: 14.spMin,
                      color: countdown.value > 0
                          ? AppColors.textSecondary
                          : AppColors.primary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
