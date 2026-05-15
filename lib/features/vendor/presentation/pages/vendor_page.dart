import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../shared/services/app_globals.dart';
import '../../../../shared/services/navigation_service.dart';
import 'vendor_products_page.dart';
import 'vendor_orders_page.dart';

class VendorPage extends HookWidget {
  const VendorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final isDark = themeMode == ThemeMode.dark;

    final textColor = isDark ? AppColors.white : AppColors.accent;

    final accountType = sl<AppGlobals>().accountType.value;
    final isStaff = accountType == 'VENDOR_STAFF';

    return Scaffold(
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
          'Vendor Panel',
          style: Inter.w7.copyWith(fontSize: 20.spMin, color: textColor),
        ),
      ),
      body: GridView.count(
        padding: EdgeInsets.all(16.w),
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        children: [
          _buildDashboardCard(
            context,
            'Products',
            FontAwesomeIcons.boxesStacked,
            () {
              sl<NavigationService>().pushNamed(AppRoute.vendorProducts);
            },
            textColor,
          ),
          if (!isStaff)
            _buildDashboardCard(
              context,
              'Earnings',
              FontAwesomeIcons.moneyBillTrendUp,
              () {
                sl<NavigationService>().pushNamed(AppRoute.vendorSettings);
              },
              textColor,
            ),
          _buildDashboardCard(
            context,
            'Orders',
            FontAwesomeIcons.clipboardList,
            () {
              sl<NavigationService>().pushNamed(AppRoute.vendorOrders);
            },
            textColor,
          ),
          if (!isStaff)
            _buildDashboardCard(
              context,
              'Payouts',
              FontAwesomeIcons.creditCard,
              () {
                sl<NavigationService>().pushNamed(AppRoute.vendorSettings);
              },
              textColor,
            ),
          if (!isStaff)
            _buildDashboardCard(
              context,
              'Settings',
              FontAwesomeIcons.gears,
              () {
                sl<NavigationService>().pushNamed(AppRoute.vendorSettings);
              },
              textColor,
            ),
        ],
      ),
    );
  }

  Widget _buildDashboardCard(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
    Color textColor,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBgColor = isDark ? AppColors.darkSurface : AppColors.white;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: cardBgColor,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(
              icon,
              size: 40.r,
              color: AppColors.primary,
            ),
            SizedBox(height: 16.h),
            Text(
              title,
              style: Inter.w6.copyWith(fontSize: 16.spMin, color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}
