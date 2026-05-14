import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';

class OrderListPage extends HookWidget {
  const OrderListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = useValueListenable(sl<ValueNotifier<ThemeMode>>());
    final isDark = themeMode == ThemeMode.dark;

    final textColor = isDark ? AppColors.white : AppColors.accent;
    final cardBgColor = isDark ? AppColors.darkSurface : AppColors.white;

    return Scaffold(
      // backgroundColor removed to use theme default
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: FaIcon(FontAwesomeIcons.arrowLeft, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'My Orders',
          style: Inter.w7.copyWith(fontSize: 20.spMin, color: textColor),
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16.w),
        itemCount: 3, // Dummy count
        itemBuilder: (context, index) {
          return _buildOrderItem(isDark, textColor, cardBgColor);
        },
      ),
    );
  }

  Widget _buildOrderItem(bool isDark, Color textColor, Color cardBgColor) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.transparent : AppColors.accent.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Order #12345',
                style: Inter.w6.copyWith(fontSize: 14.spMin, color: textColor),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  'Processing',
                  style: Inter.w6.copyWith(fontSize: 12.spMin, color: AppColors.primary),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            '2 Items • \$199.98',
            style: Inter.w5.copyWith(fontSize: 14.spMin, color: textColor.withOpacity(0.6)),
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'May 14, 2026',
                style: Inter.w4.copyWith(fontSize: 12.spMin, color: textColor.withOpacity(0.4)),
              ),
              Text(
                'View Details',
                style: Inter.w6.copyWith(fontSize: 14.spMin, color: AppColors.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
