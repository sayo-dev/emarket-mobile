import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../theme/theme.dart';
import '../di/injection.dart';
import '../../shared/services/app_globals.dart';

class CustomTextField extends HookWidget {
  final String label;
  final String hintText;
  final IconData? icon;
  final TextEditingController controller;
  final bool isPassword;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hintText,
    this.icon,
    required this.controller,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    final isPasswordVisible = useState(false);
    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final isDark = themeMode == ThemeMode.dark;

    final textColor = isDark ? AppColors.white : AppColors.accent;
    final fieldBgColor = isDark ? AppColors.darkSurface : AppColors.white;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Inter.w5.copyWith(fontSize: 14.spMin, color: textColor),
        ),
        SizedBox(height: 8.h),
        Container(
          decoration: BoxDecoration(
            color: fieldBgColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.primary.withOpacity(0.2)),
          ),
          child: TextField(
            controller: controller,
            obscureText: isPassword && !isPasswordVisible.value,
            style: Inter.w4.copyWith(fontSize: 14.spMin, color: textColor),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: Inter.w4.copyWith(fontSize: 14.spMin, color: textColor.withOpacity(0.4)),
              prefixIcon: icon != null
                  ? Padding(
                      padding: EdgeInsets.all(14.r),
                      child: FaIcon(icon!, color: AppColors.primary, size: 18.r),
                    )
                  : null,
              suffixIcon: isPassword
                  ? IconButton(
                      icon: FaIcon(
                        isPasswordVisible.value ? FontAwesomeIcons.eye : FontAwesomeIcons.eyeSlash,
                        color: textColor.withOpacity(0.4),
                        size: 18.r,
                      ),
                      onPressed: () {
                        isPasswordVisible.value = !isPasswordVisible.value;
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            ),
          ),
        ),
      ],
    );
  }
}
