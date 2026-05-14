import 'package:emarket/shared/services/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../shared/services/app_globals.dart';
import '../../data/models/product_response.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';

class ProductDetailPage extends HookWidget {
  const ProductDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final accountType = useValueListenable(sl<AppGlobals>().accountType);

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final product = args?['product'] as ProductResponse?;

    if (product == null) {
      return const Scaffold(body: Center(child: Text('Product not found')));
    }

    final isDark = themeMode == ThemeMode.dark;
    final textColor = isDark ? AppColors.white : AppColors.accent;
    final cardBgColor = isDark ? AppColors.darkSurface : AppColors.white;

    final isAdmin = accountType == 'PLATFORM_ADMIN';
    final isVendor =
        accountType == 'VENDOR_ADMIN' || accountType == 'VENDOR_STAFF';
    final showAddToCart = !isAdmin && !isVendor;

    final variantId = product.variants.isNotEmpty
        ? product.variants.first.id
        : null;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400.h,
            forceMaterialTransparency: true,
            backgroundColor: AppColors.primary.withOpacity(0.1),
            pinned: true,
            leading: Navigator.canPop(context)
                ? IconButton(
                    icon: Icon(Icons.arrow_back, color: textColor),
                    onPressed: () => Navigator.pop(context),
                  )
                : null,
            actions: [
              if (showAddToCart)
                BlocBuilder<CartBloc, CartState>(
                  builder: (context, state) {
                    int quantity = 0;
                    if (state is CartLoaded) {
                      quantity = state.cart.items.fold(
                        0,
                        (sum, item) => sum + item.quantity,
                      );
                    }
                    return IconButton(
                      icon: Stack(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(right: 6.w, top: 2.h),
                            child: FaIcon(
                              FontAwesomeIcons.cartShopping,
                              color: textColor,
                            ),
                          ),
                          if (quantity > 0)
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                padding: EdgeInsets.all(2.r),
                                decoration: const BoxDecoration(
                                  color: Colors.redAccent,
                                  shape: BoxShape.circle,
                                ),
                                constraints: BoxConstraints(
                                  minWidth: 16.r,
                                  minHeight: 16.r,
                                ),
                                child: Center(
                                  child: Text(
                                    '$quantity',
                                    style: Inter.w7.copyWith(
                                      color: Colors.white,
                                      fontSize: 10.spMin,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      onPressed: () {
                        sl<NavigationService>().pushNamed(AppRoute.cart);
                      },
                    );
                  },
                ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppColors.primary.withOpacity(0.1),
                child: product.imageUrl != null
                    ? CachedNetworkImage(
                        imageUrl: product.imageUrl!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        placeholder: (context, url) => Skeletonizer(
                          enabled: true,
                          child: Container(
                            color: AppColors.primary.withOpacity(0.4),
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                        errorWidget: (context, url, error) => const Center(
                          child: Icon(Icons.error, color: Colors.red),
                        ),
                      )
                    : Center(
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
                        product.name,
                        style: Inter.w7.copyWith(
                          fontSize: 24.spMin,
                          color: textColor,
                        ),
                      ),
                      Text(
                        '₦${product.basePrice.toStringAsFixed(2)}',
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
                    product.description,
                    style: Inter.w4.copyWith(
                      fontSize: 14.spMin,
                      color: textColor.withOpacity(0.7),
                      height: 1.5,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(height: 40.h),
                  if (showAddToCart)
                    CustomButton(
                      text: 'Add to Cart',
                      onPressed: () {
                        if (variantId != null) {
                          context.read<CartBloc>().add(
                            CartItemAdded(variantId, 1),
                          );
                          AppSnackbar.success('Added to cart');
                        } else {
                          AppSnackbar.error(
                            'This product has no available variants',
                          );
                        }
                      },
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
