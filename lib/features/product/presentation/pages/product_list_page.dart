import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../shared/services/navigation_service.dart';

class ProductListPage extends HookWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final searchController = useTextEditingController();
    final themeMode = useValueListenable(sl<ValueNotifier<ThemeMode>>());
    final isDark = themeMode == ThemeMode.dark;

    final textColor = isDark ? AppColors.white : AppColors.accent;
    final cardBgColor = isDark ? AppColors.darkSurface : AppColors.white;

    return Scaffold(
      // backgroundColor removed to use theme default
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        title: Text(
          'E-Market',
          style: Inter.w7.copyWith(fontSize: 20.spMin, color: textColor),
        ),
        actions: [
          IconButton(
            icon: FaIcon(FontAwesomeIcons.receipt, color: textColor),
            onPressed: () {
              sl<NavigationService>().pushNamed(AppRoute.orders);
            },
          ),
          IconButton(
            icon: FaIcon(FontAwesomeIcons.cartShopping, color: textColor),
            onPressed: () {
              sl<NavigationService>().pushNamed(AppRoute.cart);
            },
          ),
          IconButton(
            icon: FaIcon(FontAwesomeIcons.user, color: textColor),
            onPressed: () {
              sl<NavigationService>().pushNamed(AppRoute.profile);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Container(
              decoration: BoxDecoration(
                color: cardBgColor,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.primary.withOpacity(0.2)),
              ),
              child: TextField(
                controller: searchController,
                style: Inter.w4.copyWith(fontSize: 14.spMin, color: textColor),
                decoration: InputDecoration(
                  hintText: 'Search products...',
                  hintStyle: Inter.w4.copyWith(fontSize: 14.spMin, color: textColor.withOpacity(0.4)),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: FaIcon(FontAwesomeIcons.magnifyingGlass, color: AppColors.primary, size: 18.r),
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                ),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 16.w,
                mainAxisSpacing: 16.h,
              ),
              itemCount: 4, // Dummy count
              itemBuilder: (context, index) {
                return TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0.0, end: 1.0),
                  duration: Duration(milliseconds: 400 + (index * 100)),
                  curve: Curves.easeOut,
                  builder: (context, value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 20 * (1 - value)),
                        child: child,
                      ),
                    );
                  },
                  child: _buildProductCard(context, isDark, textColor, cardBgColor),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, bool isDark, Color textColor, Color cardBgColor) {
    return GestureDetector(
      onTap: () {
        sl<NavigationService>().pushNamed(AppRoute.productDetail);
      },
      child: Container(
        decoration: BoxDecoration(
          color: cardBgColor,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.transparent : AppColors.accent.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                ),
                child: Center(
                  child: FaIcon(FontAwesomeIcons.image, size: 40.r, color: AppColors.primary),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Premium Product',
                    style: Inter.w6.copyWith(fontSize: 14.spMin, color: textColor),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
                          const FaIcon(FontAwesomeIcons.solidStar, size: 16, color: Colors.amber),
                          SizedBox(width: 4.w),
                          Text(
                            '4.5',
                            style: Inter.w5.copyWith(fontSize: 12.spMin, color: textColor),
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.all(4.r),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: FaIcon(FontAwesomeIcons.plus, size: 12.r, color: AppColors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
