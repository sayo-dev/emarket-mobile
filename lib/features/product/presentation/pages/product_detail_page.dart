import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/custom_button.dart';

class ProductDetailPage extends HookWidget {
  const ProductDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = useValueListenable(sl<ValueNotifier<ThemeMode>>());
    final isDark = themeMode == ThemeMode.dark;

    final textColor = isDark ? AppColors.white : AppColors.accent;
    final cardBgColor = isDark ? AppColors.darkSurface : AppColors.white;

    return Scaffold(
      // backgroundColor removed to use theme default
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400.h,
            backgroundColor: AppColors.primary.withOpacity(0.1),
            pinned: true,
            leading: IconButton(
              icon: FaIcon(FontAwesomeIcons.arrowLeft, color: textColor),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppColors.primary.withOpacity(0.1),
                child: Center(
                  child: FaIcon(
                    FontAwesomeIcons.image,
                    size: 100.r,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Container(
              decoration: BoxDecoration(
                color: cardBgColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
              ),
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Premium Product',
                        style: Inter.w7.copyWith(
                          fontSize: 24.spMin,
                          color: textColor,
                        ),
                      ),
                      Text(
                        '\$99.99',
                        style: Inter.w7.copyWith(
                          fontSize: 24.spMin,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      const FaIcon(
                        FontAwesomeIcons.solidStar,
                        size: 20,
                        color: Colors.amber,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '4.5 (120 Reviews)',
                        style: Inter.w5.copyWith(
                          fontSize: 14.spMin,
                          color: textColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    'Description',
                    style: Inter.w6.copyWith(
                      fontSize: 16.spMin,
                      color: textColor,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'This is a premium product from E-Market. It is made with high-quality materials and designed to provide the best experience. Buy now and enjoy the luxury.',
                    style: Inter.w4.copyWith(
                      fontSize: 14.spMin,
                      color: textColor.withOpacity(0.7),
                      height: 1.5,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(height: 40.h),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(16.r),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkBackground
                              : AppColors.secondary,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: FaIcon(FontAwesomeIcons.heart, color: textColor),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: CustomButton(
                          text: 'Add to Cart',
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
