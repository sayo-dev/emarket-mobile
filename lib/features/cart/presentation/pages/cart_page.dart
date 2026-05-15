import 'package:emarket/core/widgets/app_refresher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../shared/services/app_globals.dart';
import '../bloc/cart_bloc.dart';
import '../../data/models/cart_models.dart';

class CartPage extends HookWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final isDark = themeMode == ThemeMode.dark;

    final textColor = isDark ? AppColors.white : AppColors.accent;
    final cardBgColor = isDark ? AppColors.darkSurface : AppColors.white;

    final bloc = context.read<CartBloc>();
    var cart = useState<CartResponse?>(null);

    useEffect(() {
      bloc.add(CartRequested());
      return null;
    }, const []);

    return Scaffold(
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
          'My Cart',
          style: Inter.w7.copyWith(fontSize: 20.spMin, color: textColor),
        ),
      ),
      body: AppRefresher(
        onRefresh: () async {
          bloc.add(CartRequested());
          await Future.delayed(const Duration(milliseconds: 500));
        },
        child: BlocConsumer<CartBloc, CartState>(
          listener: (context, state) {
            if (state is CartError) {
              if (state.message != 'No active cart found') {
                AppSnackbar.error(state.message);
              }
            }
          },
          builder: (context, state) {
            if (state is CartLoading) {
              return Skeletonizer(
                child: Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.all(16.w),
                        itemCount: 3,
                        itemBuilder: (context, index) {
                          return _buildCartItem(
                            context,
                            const CartItemResponse(
                              id: 1,
                              variantName: 'Loading Product Name',
                              price: 99.99,
                              quantity: 1,
                              total: 99.99,
                            ),
                            isDark,
                            textColor,
                            cardBgColor,
                          );
                        },
                      ),
                    ),
                    _buildCheckoutSection(
                      context,
                      const CartResponse(id: 1, items: [], subtotal: 99.99),
                      isDark,
                      textColor,
                      cardBgColor,
                    ),
                  ],
                ),
              );
            }

            if (state is CartError) {
              return _buildEmptyState();
            }

            if (state is CartLoaded) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                cart.value = state.cart;
              });
              final items = cart.value?.items;

              if (items?.isEmpty ?? true) {
                return _buildEmptyState();
              }

              return Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.all(16.w),
                      itemCount: items?.length,
                      itemBuilder: (context, index) {
                        final item = items![index];
                        return _buildCartItem(
                          context,
                          item,
                          isDark,
                          textColor,
                          cardBgColor,
                        );
                      },
                    ),
                  ),
                  _buildCheckoutSection(
                    context,
                    cart.value!,
                    isDark,
                    textColor,
                    cardBgColor,
                  ),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return SingleChildScrollView(
      physics: AlwaysScrollableScrollPhysics(),
      child: Container(
        height: 500.h,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(
              FontAwesomeIcons.cartShopping,
              size: 64.r,
              color: AppColors.textSecondary,
            ),
            SizedBox(height: 16.h),
            Text(
              'Your cart is empty',
              style: Inter.w5.copyWith(
                fontSize: 16.spMin,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartItem(
    BuildContext context,
    CartItemResponse item,
    bool isDark,
    Color textColor,
    Color cardBgColor,
  ) {
    final bloc = context.read<CartBloc>();

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.transparent
                : AppColors.accent.withOpacity(0.03),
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
              child: FaIcon(
                FontAwesomeIcons.image,
                size: 30.r,
                color: AppColors.primary,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.variantName,
                  style: Inter.w6.copyWith(
                    fontSize: 14.spMin,
                    color: textColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                if (item.sku != null) ...[
                  SizedBox(height: 4.h),
                  Text(
                    'SKU: ${item.sku}',
                    style: Inter.w4.copyWith(
                      fontSize: 12.spMin,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
                SizedBox(height: 4.h),
                Text(
                  '₦${item.price.toStringAsFixed(2)}',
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
                        _buildQuantityBtn(
                          icon: FontAwesomeIcons.minus,
                          textColor: textColor,
                          onTap: () {
                            if (item.quantity > 1) {
                              bloc.add(
                                CartItemUpdated(item.id, item.quantity - 1),
                              );
                            }
                          },
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          '${item.quantity}',
                          style: Inter.w6.copyWith(
                            fontSize: 14.spMin,
                            color: textColor,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        _buildQuantityBtn(
                          icon: FontAwesomeIcons.plus,
                          textColor: textColor,
                          onTap: () {
                            bloc.add(
                              CartItemUpdated(item.id, item.quantity + 1),
                            );
                          },
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const FaIcon(
                        FontAwesomeIcons.trash,
                        color: Colors.redAccent,
                        size: 18,
                      ),
                      onPressed: () {
                        bloc.add(CartItemRemoved(item.id));
                      },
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

  Widget _buildQuantityBtn({
    required IconData icon,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(4.r),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.primary.withOpacity(0.2)),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: FaIcon(icon, size: 12.r, color: textColor),
      ),
    );
  }

  Widget _buildCheckoutSection(
    BuildContext context,
    CartResponse cart,
    bool isDark,
    Color textColor,
    Color cardBgColor,
  ) {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.transparent
                : AppColors.accent.withOpacity(0.05),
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
                style: Inter.w5.copyWith(
                  fontSize: 16.spMin,
                  color: textColor.withOpacity(0.6),
                ),
              ),
              Text(
                '₦${cart.subtotal.toStringAsFixed(2)}',
                style: Inter.w7.copyWith(fontSize: 24.spMin, color: textColor),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          CustomButton(
            text: 'Proceed to Checkout',
            onPressed: () {
              context.read<CartBloc>().add(CartCheckoutRequested());
            },
          ),
        ],
      ),
    );
  }
}
