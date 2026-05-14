import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../shared/services/navigation_service.dart';
import '../../../../core/widgets/custom_button.dart';

class ProfilePage extends HookWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = useValueListenable(sl<ValueNotifier<ThemeMode>>());

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: themeMode == ThemeMode.dark ? AppColors.white : AppColors.accent),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Profile',
          style: Inter.w7.copyWith(fontSize: 20.spMin, color: themeMode == ThemeMode.dark ? AppColors.white : AppColors.accent),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            _buildAvatar(),
            SizedBox(height: 16.h),
            Text(
              'John Doe',
              style: Inter.w7.copyWith(fontSize: 22.spMin, color: themeMode == ThemeMode.dark ? AppColors.white : AppColors.accent),
            ),
            SizedBox(height: 4.h),
            Text(
              'john.doe@example.com',
              style: Inter.w4.copyWith(fontSize: 14.spMin, color: (themeMode == ThemeMode.dark ? AppColors.white : AppColors.accent).withOpacity(0.6)),
            ),
            SizedBox(height: 40.h),
            _buildTile(
              context,
              icon: FontAwesomeIcons.receipt,
              title: 'My Orders',
              onTap: () {
                sl<NavigationService>().pushNamed(AppRoute.orders);
              },
            ),
            _buildTile(
              context,
              icon: FontAwesomeIcons.heart,
              title: 'Wishlist',
              onTap: () {},
            ),
            _buildTile(
              context,
              icon: FontAwesomeIcons.moon,
              title: 'Dark Mode',
              trailing: Switch(
                value: themeMode == ThemeMode.dark,
                onChanged: (value) {
                  sl<ValueNotifier<ThemeMode>>().value = value ? ThemeMode.dark : ThemeMode.light;
                },
                activeColor: AppColors.primary,
              ),
            ),
            _buildTile(
              context,
              icon: FontAwesomeIcons.circleQuestion,
              title: 'Help & Support',
              onTap: () {},
            ),
            SizedBox(height: 40.h),
            CustomButton(
              text: 'Logout',
              onPressed: () {
                sl<NavigationService>().pushNamedAndRemoveUntil(AppRoute.login);
              },
              backgroundColor: Colors.redAccent.withOpacity(0.1),
              textColor: Colors.redAccent,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      height: 100.r,
      width: 100.r,
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: FaIcon(
          FontAwesomeIcons.user,
          size: 40.r,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    final isDark = sl<ValueNotifier<ThemeMode>>().value == ThemeMode.dark;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: ListTile(
        onTap: onTap,
        leading: FaIcon(icon, color: AppColors.primary, size: 20.r),
        title: Text(
          title,
          style: Inter.w6.copyWith(fontSize: 16.spMin, color: isDark ? AppColors.white : AppColors.accent),
        ),
        trailing: trailing ?? FaIcon(FontAwesomeIcons.chevronRight, color: (isDark ? AppColors.white : AppColors.accent).withOpacity(0.4), size: 16.r),
      ),
    );
  }
}
