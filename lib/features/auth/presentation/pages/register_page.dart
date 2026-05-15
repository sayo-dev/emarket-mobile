import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../shared/services/app_globals.dart';
import '../../../../shared/services/navigation_service.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../shared/services/loading_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../data/repository.dart';
import '../../data/models/register_account_request.dart';
import '../../data/models/vendor_request.dart';

class RegisterPage extends HookWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final role = args?['role'] ?? 'customer';
    final isVendor = role == 'vendor';

    final nameController = useTextEditingController();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();

    final businessNameController = useTextEditingController();
    final phoneController = useTextEditingController();

    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final isDark = themeMode == ThemeMode.dark;
    final load = sl<LoadingService>();

    final textColor = isDark ? AppColors.white : AppColors.accent;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLoading) {
          load.show();
        } else {
          load.hide();
        }

        if (state is AuthRegistrationSuccess) {
          sl<NavigationService>().pushNamed(
            AppRoute.verifyOtp,
            arguments: {'email': emailController.text},
          );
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
            isVendor ? 'Register as Vendor' : 'Create Account',
            style: Inter.w7.copyWith(fontSize: 20.spMin, color: textColor),
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isVendor ? 'Partner with us' : 'Join our community',
                style: Inter.w7.copyWith(fontSize: 24.spMin, color: textColor),
              ),
              SizedBox(height: 8.h),
              Text(
                'Fill in the details to get started.',
                style: Inter.w4.copyWith(
                  fontSize: 14.spMin,
                  color: textColor.withOpacity(0.6),
                ),
              ),
              SizedBox(height: 32.h),

              if (isVendor) ...[
                CustomTextField(
                  label: 'Business Name',
                  hintText: 'Enter business name',
                  icon: FontAwesomeIcons.building,
                  controller: businessNameController,
                ),
                SizedBox(height: 20.h),
                CustomTextField(
                  label: 'Business Email',
                  hintText: 'Enter business email',
                  icon: FontAwesomeIcons.envelope,
                  controller: emailController,
                ),
                SizedBox(height: 20.h),
                CustomTextField(
                  label: 'Phone Number',
                  hintText: 'Enter phone number',
                  icon: FontAwesomeIcons.phone,
                  controller: phoneController,
                ),
                SizedBox(height: 20.h),
                CustomTextField(
                  label: 'Admin Name',
                  hintText: 'Enter admin name',
                  icon: FontAwesomeIcons.user,
                  controller: nameController,
                ),
              ] else ...[
                CustomTextField(
                  label: 'Full Name',
                  hintText: 'Enter your full name',
                  icon: FontAwesomeIcons.user,
                  controller: nameController,
                ),
                SizedBox(height: 20.h),
                CustomTextField(
                  label: 'Email Address',
                  hintText: 'Enter your email',
                  icon: FontAwesomeIcons.envelope,
                  controller: emailController,
                ),
              ],

              SizedBox(height: 20.h),
              CustomTextField(
                label: 'Password',
                hintText: 'Enter your password',
                icon: FontAwesomeIcons.lock,
                controller: passwordController,
                isPassword: true,
              ),
              SizedBox(height: 40.h),
              CustomButton(
                text: 'Sign Up',
                onPressed: () {
                  if (isVendor) {
                    context.read<AuthBloc>().add(
                      AuthRegisterVendorRequested(
                        VendorRequest(
                          businessName: businessNameController.text,
                          businessEmail: emailController.text,
                          phone: phoneController.text,
                          adminName: nameController.text,
                          adminEmail: emailController.text,
                          password: passwordController.text,
                        ),
                      ),
                    );
                  } else {
                    context.read<AuthBloc>().add(
                      AuthRegisterCustomerRequested(
                        RegisterAccountRequest(
                          name: nameController.text,
                          email: emailController.text,
                          password: passwordController.text,
                        ),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
