import 'package:emarket/core/widgets/app_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../shared/services/navigation_service.dart';
import '../../../../core/widgets/app_refresher.dart';
import '../../../product/presentation/bloc/product_bloc.dart';
import '../../../profile/presentation/bloc/profile_bloc.dart';
import '../../../product/data/models/product_response.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/utils/logger.dart';
import '../../../../shared/services/app_globals.dart';

class VendorProductsPage extends HookWidget {
  const VendorProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final isDark = themeMode == ThemeMode.dark;
    final textColor = isDark ? AppColors.white : AppColors.accent;
    final cardBgColor = isDark ? AppColors.darkSurface : AppColors.white;

    var products = useState(<ProductResponse>[]);

    useEffect(() {
      context.read<ProfileBloc>().add(ProfileRequested());
      return null;
    }, []);

    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is ProfileLoaded) {
          final vendorId = state.profile.vendorProfile?.id;
          if (vendorId != null) {
            context.read<ProductBloc>().add(
              ProductListRequested(vendorId: vendorId),
            );
          }
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          forceMaterialTransparency: true,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
          title: Text(
            'My Products',
            style: Inter.w6.copyWith(fontSize: 18.spMin, color: textColor),
          ),
        ),
        body: AppRefresher(
          onRefresh: () async {
            final profileState = context.read<ProfileBloc>().state;
            if (profileState is ProfileLoaded) {
              final vendorId = profileState.profile.vendorProfile?.id;
              if (vendorId != null) {
                context.read<ProductBloc>().add(
                  ProductListRequested(vendorId: vendorId),
                );
              }
            }
          },
          child: BlocConsumer<ProductBloc, ProductState>(
            listener: (context, state) {
              if (state is ProductError) {
                AppSnackbar.error(state.message);
              }
            },
            builder: (context, state) {
              if (state is ProductLoading) {
                return Skeletonizer(
                  enabled: true,
                  child: GridView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 16.w,
                      mainAxisSpacing: 16.h,
                    ),
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return _buildDummyCard(isDark, textColor, cardBgColor);
                    },
                  ),
                );
              }
              if (state is ProductError) {
                return _buildEmptyState(textColor, 'No products found');
              }
              if (state is ProductLoaded) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  products.value = state.products;
                });
                if (products.value.isEmpty) {
                  return _buildEmptyState(textColor, 'No products yet.');
                }
                return GridView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 16.w,
                    mainAxisSpacing: 16.h,
                  ),
                  itemCount: products.value.length,
                  itemBuilder: (context, index) {
                    final product = products.value![index];
                    return _buildProductCard(
                      context,
                      isDark,
                      textColor,
                      cardBgColor,
                      product,
                    );
                  },
                );
              }
              return _buildEmptyState(textColor, 'No products yet.');
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColors.primary,
          onPressed: () {
            sl<NavigationService>().pushNamed(AppRoute.addProduct);
          },
          child: const Icon(Icons.add, color: AppColors.white),
        ),
      ),
    );
  }

  Widget _buildEmptyState(Color textColor, String message) {
    return SingleChildScrollView(
      physics: AlwaysScrollableScrollPhysics(),
      child: Container(
        height: 500.h,
        alignment: AlignmentGeometry.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 64.r,
              color: textColor.withOpacity(0.5),
            ),
            SizedBox(height: 16.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Inter.w5.copyWith(
                fontSize: 16.spMin,
                color: textColor.withOpacity(0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDummyCard(bool isDark, Color textColor, Color cardBgColor) {
    return Container(
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(16.r),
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
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(width: 100.w, height: 14.h, color: Colors.grey),
                SizedBox(height: 4.h),
                Container(width: 60.w, height: 16.h, color: Colors.grey),
              ],
            ),
          ),
        ],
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
