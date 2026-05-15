import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../shared/services/navigation_service.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../shared/services/app_globals.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../bloc/profile_bloc.dart';
import '../../data/models/user_profile_response.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfilePage extends HookWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final isDark = themeMode == ThemeMode.dark;
    final textColor = isDark ? AppColors.white : AppColors.accent;

    useEffect(() {
      context.read<ProfileBloc>().add(ProfileRequested());
      return null;
    }, []);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        forceMaterialTransparency: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: Navigator.canPop(context)
            ? IconButton(
                icon: Icon(
                  Icons.arrow_back,
                  color: textColor,
                ),
                onPressed: () => Navigator.pop(context),
              )
            : null,
        title: Text(
          'Profile',
          style: Inter.w7.copyWith(
            fontSize: 20.spMin,
            color: textColor,
          ),
        ),
      ),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileError) {
            AppSnackbar.error(state.message);
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading || state is ProfileInitial) {
            return Skeletonizer(
              enabled: true,
              child: _buildContent(
                context,
                isDark,
                textColor,
                const UserProfileResponse(
                  id: '1',
                  name: 'Loading Name',
                  email: 'loading.email@example.com',
                  accountType: 'CUSTOMER',
                  isVerified: false,
                ),
              ),
            );
          }
          if (state is ProfileLoaded) {
            return _buildContent(context, isDark, textColor, state.profile);
          }
          return Center(
            child: Text(
              'Failed to load profile',
              style: Inter.w5.copyWith(color: textColor),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    bool isDark,
    Color textColor,
    UserProfileResponse profile,
  ) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(24.w),
      child: Column(
        children: [
          _buildAvatar(),
          SizedBox(height: 16.h),
          Text(
            profile.name,
            style: Inter.w7.copyWith(
              fontSize: 22.spMin,
              color: textColor,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            profile.email,
            style: Inter.w4.copyWith(
              fontSize: 14.spMin,
              color: textColor.withOpacity(0.6),
            ),
          ),
          SizedBox(height: 8.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Text(
              profile.accountType,
              style: Inter.w6.copyWith(
                fontSize: 12.spMin,
                color: AppColors.primary,
              ),
            ),
          ),
          SizedBox(height: 32.h),
          
          if (profile.vendorProfile != null) ...[
            _buildSectionTitle(textColor, 'Business Details'),
            SizedBox(height: 12.h),
            _buildTile(
              context,
              icon: FontAwesomeIcons.store,
              title: 'Business Name',
              trailing: Text(
                profile.vendorProfile!.businessName ?? 'N/A',
                style: Inter.w5.copyWith(color: textColor),
              ),
            ),
            _buildTile(
              context,
              icon: FontAwesomeIcons.envelope,
              title: 'Business Email',
              trailing: Text(
                profile.vendorProfile!.businessEmail ?? 'N/A',
                style: Inter.w5.copyWith(color: textColor),
              ),
            ),
            _buildTile(
              context,
              icon: FontAwesomeIcons.phone,
              title: 'Phone',
              trailing: Text(
                profile.vendorProfile!.phone ?? 'N/A',
                style: Inter.w5.copyWith(color: textColor),
              ),
            ),
            SizedBox(height: 24.h),
          ],

          _buildSectionTitle(textColor, 'Settings'),
          SizedBox(height: 12.h),
          if (profile.accountType != 'PLATFORM_ADMIN')
            _buildTile(
              context,
              icon: FontAwesomeIcons.receipt,
              title: 'My Orders',
              onTap: () {
                if (profile.accountType == 'VENDOR_ADMIN' || profile.accountType == 'VENDOR_STAFF') {
                  sl<NavigationService>().pushNamed(AppRoute.vendorOrders);
                } else {
                  sl<NavigationService>().pushNamed(AppRoute.orders);
                }
              },
            ),
          _buildTile(
            context,
            icon: FontAwesomeIcons.moon,
            title: 'Dark Mode',
            trailing: Switch(
              trackOutlineColor: WidgetStateProperty.all<Color>(
                Colors.transparent,
              ),
              trackColor: isDark
                  ? WidgetStateProperty.all<Color>(Colors.white)
                  : WidgetStateProperty.all<Color>(AppColors.primary),
              thumbColor: isDark
                  ? WidgetStateProperty.all<Color>(AppColors.primary)
                  : WidgetStateProperty.all<Color>(AppColors.white),
              value: isDark,
              onChanged: (value) {
                sl<AppGlobals>().setThemeMode(
                  value ? ThemeMode.dark : ThemeMode.light,
                );
              },
              activeColor: AppColors.primary,
            ),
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
    );
  }

  Widget _buildSectionTitle(Color textColor, String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: Inter.w7.copyWith(
          fontSize: 16.spMin,
          color: textColor.withOpacity(0.5),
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
    final isDark = sl<AppGlobals>().themeMode.value == ThemeMode.dark;
    final cardBgColor = isDark ? AppColors.darkSurface : AppColors.white;
    final textColor = isDark ? AppColors.white : AppColors.accent;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: ListTile(
        onTap: onTap,
        leading: FaIcon(icon, color: AppColors.primary, size: 20.r),
        title: Text(
          title,
          style: Inter.w6.copyWith(
            fontSize: 16.spMin,
            color: textColor,
          ),
        ),
        trailing: trailing ??
            FaIcon(
              FontAwesomeIcons.chevronRight,
              color: textColor.withOpacity(0.4),
              size: 16.r,
            ),
      ),
    );
  }
}
