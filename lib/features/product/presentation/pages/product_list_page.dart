import 'dart:async';
import 'package:emarket/core/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../shared/services/navigation_service.dart';
import '../../../../shared/services/app_globals.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/product_bloc.dart';
import '../../data/models/product_response.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../profile/presentation/bloc/profile_bloc.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../core/widgets/app_refresher.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ProductListPage extends HookWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final searchController = useTextEditingController();
    final currentPage = useState<int>(1);
    final scrollController = useScrollController();
    final debouncer = useRef<Timer?>(null);
    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final isDark = themeMode == ThemeMode.dark;

    final textColor = isDark ? AppColors.white : AppColors.accent;
    final cardBgColor = isDark ? AppColors.darkSurface : AppColors.white;

    useEffect(() {
      context.read<ProductBloc>().add(const ProductListRequested());
      context.read<ProfileBloc>().add(ProfileRequested());

      void onScroll() {
        if (scrollController.position.pixels ==
            scrollController.position.maxScrollExtent) {
          currentPage.value++;
          context.read<ProductBloc>().add(
            ProductListRequested(
              page: currentPage.value,
              name: searchController.text,
            ),
          );
        }
      }

      scrollController.addListener(onScroll);
      return () => scrollController.removeListener(onScroll);
    }, [scrollController]);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        forceMaterialTransparency: true,
        elevation: 0,
        title: Text(
          'E-Market',
          style: Inter.w7.copyWith(fontSize: 20.spMin, color: textColor),
        ),
        actions: [
          if (!sl<AppGlobals>().isVendor && !sl<AppGlobals>().isAdmin)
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
      ),
      drawer: _buildDrawer(context, isDark, textColor, cardBgColor),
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
                onChanged: (value) {
                  debouncer.value?.cancel();
                  debouncer.value = Timer(const Duration(milliseconds: 500), () {
                    currentPage.value = 1;
                    context.read<ProductBloc>().add(ProductListRequested(name: value));
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search products...',
                  hintStyle: Inter.w4.copyWith(
                    fontSize: 14.spMin,
                    color: textColor.withOpacity(0.4),
                  ),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: FaIcon(
                      FontAwesomeIcons.magnifyingGlass,
                      color: AppColors.primary,
                      size: 18.r,
                    ),
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 14.h,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: AppRefresher(
              onRefresh: () async {
                context.read<ProductBloc>().add(const ProductListRequested());
              },
              child: BlocListener<ProductBloc, ProductState>(
                listener: (context, state) {
                  if (state is ProductError) {
                    AppSnackbar.error(state.message);
                  }
                },
                child: BlocBuilder<ProductBloc, ProductState>(
                  builder: (context, state) {
                    if (state is ProductLoading) {
                      return Skeletonizer(
                        enabled: true,
                        child: GridView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.75,
                                crossAxisSpacing: 16.w,
                                mainAxisSpacing: 16.h,
                              ),
                          itemCount: 4,
                          itemBuilder: (context, index) {
                            return _buildProductCard(
                              context,
                              isDark,
                              textColor,
                              cardBgColor,
                              const ProductResponse(
                                id: 0,
                                name: 'Loading Product Name',
                                description: 'Loading Description',
                                basePrice: 0.0,
                                productStatus: 'ACTIVE',
                                vendorId: '',
                                categoryName: '',
                                variants: [],
                              ),
                            );
                          },
                        ),
                      );
                    }
                    if (state is ProductError) {
                      return _buildEmptyState(textColor);
                    }
                    if (state is ProductLoaded) {
                      final products = state.products;
                      if (products.isEmpty) {
                        return _buildEmptyState(textColor);
                      }
                      return GridView.builder(
                        controller: scrollController,
                        padding: EdgeInsets.only(
                          left: 16.w,
                          right: 16.w,
                          bottom: 20.h,
                        ),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 16.w,
                          mainAxisSpacing: 16.h,
                        ),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return TweenAnimationBuilder<double>(
                            tween: Tween<double>(begin: 0.0, end: 1.0),
                            duration: Duration(
                              milliseconds: 400 + (index * 100),
                            ),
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
                            child: _buildProductCard(
                              context,
                              isDark,
                              textColor,
                              cardBgColor,
                              product,
                            ),
                          );
                        },
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer(
    BuildContext context,
    bool isDark,
    Color textColor,
    Color cardBgColor,
  ) {
    return Drawer(
      // backgroundColor removed to use theme default (DrawerThemeData)
      child: Column(
        children: [
          BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoaded) {
                return UserAccountsDrawerHeader(
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                  ),
                  currentAccountPicture: CircleAvatar(
                    backgroundColor: AppColors.primary.withOpacity(0.2),
                    child: FaIcon(
                      FontAwesomeIcons.user,
                      size: 30.r,
                      color: AppColors.primary,
                    ),
                  ),
                  accountName: Text(
                    state.profile.name,
                    style: Inter.w7.copyWith(
                      fontSize: 16.spMin,
                      color: textColor,
                    ),
                  ),
                  accountEmail: Text(
                    state.profile.email,
                    style: Inter.w4.copyWith(
                      fontSize: 14.spMin,
                      color: textColor.withOpacity(0.6),
                    ),
                  ),
                );
              }
              return UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                ),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: AppColors.primary.withOpacity(0.2),
                  child: FaIcon(
                    FontAwesomeIcons.user,
                    size: 30.r,
                    color: AppColors.primary,
                  ),
                ),
                accountName: const SizedBox.shrink(),
                accountEmail: const SizedBox.shrink(),
              );
            },
          ),
          ListTile(
            leading: FaIcon(
              FontAwesomeIcons.user,
              color: AppColors.primary,
              size: 20.r,
            ),
            title: Text(
              'Profile',
              style: Inter.w6.copyWith(fontSize: 16.spMin, color: textColor),
            ),
            onTap: () {
              Navigator.pop(context); // Close drawer
              sl<NavigationService>().pushNamed(AppRoute.profile);
            },
          ),
          if (!sl<AppGlobals>().isAdmin && !sl<AppGlobals>().isVendor)
            ListTile(
              leading: FaIcon(
                FontAwesomeIcons.receipt,
                color: AppColors.primary,
                size: 20.r,
              ),
              title: Text(
                'My Orders',
                style: Inter.w6.copyWith(fontSize: 16.spMin, color: textColor),
              ),
              onTap: () {
                Navigator.pop(context); // Close drawer
                sl<NavigationService>().pushNamed(AppRoute.orders);
              },
            ),
          if (sl<AppGlobals>().isAdmin)
            ListTile(
              leading: FaIcon(
                FontAwesomeIcons.userShield,
                color: AppColors.primary,
                size: 20.r,
              ),
              title: Text(
                'Admin Panel',
                style: Inter.w6.copyWith(fontSize: 16.spMin, color: textColor),
              ),
              onTap: () {
                Navigator.pop(context); // Close drawer
                sl<NavigationService>().pushNamed(AppRoute.admin);
              },
            ),
          if (sl<AppGlobals>().isVendor)
            ListTile(
              leading: FaIcon(
                FontAwesomeIcons.store,
                color: AppColors.primary,
                size: 20.r,
              ),
              title: Text(
                'Vendor Panel',
                style: Inter.w6.copyWith(fontSize: 16.spMin, color: textColor),
              ),
              onTap: () {
                Navigator.pop(context); // Close drawer
                sl<NavigationService>().pushNamed(AppRoute.vendor);
              },
            ),
          const Spacer(),
          ListTile(
            leading: const FaIcon(
              FontAwesomeIcons.arrowRightFromBracket,
              color: Colors.redAccent,
              size: 20,
            ),
            title: Text(
              'Logout',
              style: Inter.w6.copyWith(
                fontSize: 16.spMin,
                color: Colors.redAccent,
              ),
            ),
            onTap: () {
              Navigator.pop(context); // Close drawer
              sl<NavigationService>().pushNamedAndRemoveUntil(AppRoute.login);
            },
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }

  Widget _buildEmptyState(Color textColor) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Container(
        height: 500.h,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(
              FontAwesomeIcons.circleExclamation,
              size: 60.r,
              color: AppColors.primary.withOpacity(0.5),
            ),
            SizedBox(height: 16.h),
            Text(
              'No products found',
              style: Inter.w6.copyWith(fontSize: 16.spMin, color: textColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(
    BuildContext context,
    bool isDark,
    Color textColor,
    Color cardBgColor,
    ProductResponse product,
  ) {
    return GestureDetector(
      onTap: () {
        Console.log("product-image", product.toString());
        sl<NavigationService>().pushNamed(
          AppRoute.productDetail,
          arguments: {'product': product},
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: cardBgColor,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.transparent
                  : AppColors.accent.withOpacity(0.05),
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
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(16.r),
                  ),
                ),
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
                          size: 40.r,
                          color: AppColors.primary,
                        ),
                      ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: Inter.w6.copyWith(
                      fontSize: 14.spMin,
                      color: textColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '₦${product.basePrice.toStringAsFixed(2)}',
                    style: Inter.w7.copyWith(
                      fontSize: 16.spMin,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const FaIcon(
                            FontAwesomeIcons.solidStar,
                            size: 16,
                            color: Colors.amber,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            product.averageRating?.toStringAsFixed(1) ?? '0.0',
                            style: Inter.w5.copyWith(
                              fontSize: 12.spMin,
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                      if (!sl<AppGlobals>().isVendor &&
                          !sl<AppGlobals>().isAdmin)
                        GestureDetector(
                          onTap: () {
                            final variantId = product.variants.isNotEmpty
                                ? product.variants.first.id
                                : null;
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
                          child: Skeleton.shade(
                            child: Container(
                              padding: EdgeInsets.all(4.r),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              child: FaIcon(
                                FontAwesomeIcons.plus,
                                size: 12.r,
                                color: AppColors.white,
                              ),
                            ),
                          ),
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
