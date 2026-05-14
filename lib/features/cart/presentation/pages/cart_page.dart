import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/di/injection.dart';

class CartPage extends HookWidget {
  const CartPage({super.key});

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
          'My Cart',
          style: Inter.w7.copyWith(fontSize: 20.spMin, color: textColor),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: 2, // Dummy count
              itemBuilder: (context, index) {
                return _buildCartItem(isDark, textColor, cardBgColor);
              },
            ),
          ),
          _buildCheckoutSection(isDark, textColor, cardBgColor),
        ],
      ),
    );
  }

  Widget _buildCartItem(bool isDark, Color textColor, Color cardBgColor) {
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
      padding: EdgeInsets.all(12.w),
      child: Row(
        children: [
          Container(
            height: 80.h,
            width: 80.w,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Center(
              child: FaIcon(FontAwesomeIcons.image, size: 30.r, color: AppColors.primary),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Premium Product',
                  style: Inter.w6.copyWith(fontSize: 14.spMin, color: textColor),
                ),
                SizedBox(height: 4.h),
                Text(
                  '\$99.99',
                  style: Inter.w7.copyWith(fontSize: 16.spMin, color: AppColors.primary),
                ),
                SizedBox(height: 8.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        _buildQuantityBtn(icon: FontAwesomeIcons.minus, textColor: textColor),
                        SizedBox(width: 12.w),
                        Text(
                          '1',
                          style: Inter.w6.copyWith(fontSize: 14.spMin, color: textColor),
                        ),
                        SizedBox(width: 12.w),
                        _buildQuantityBtn(icon: FontAwesomeIcons.plus, textColor: textColor),
                      ],
                    ),
                    IconButton(
                      icon: const FaIcon(FontAwesomeIcons.trash, color: Colors.redAccent, size: 18),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityBtn({required IconData icon, required Color textColor}) {
    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: FaIcon(icon, size: 12.r, color: textColor),
    );
  }

  Widget _buildCheckoutSection(bool isDark, Color textColor, Color cardBgColor) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.transparent : AppColors.accent.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total:',
                style: Inter.w5.copyWith(fontSize: 16.spMin, color: textColor.withOpacity(0.6)),
              ),
              Text(
                '\$199.98',
                style: Inter.w7.copyWith(fontSize: 24.spMin, color: textColor),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          CustomButton(
            text: 'Proceed to Checkout',
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
