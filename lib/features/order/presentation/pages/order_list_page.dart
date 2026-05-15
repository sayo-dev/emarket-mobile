import 'package:emarket/core/widgets/app_refresher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../shared/services/app_globals.dart';
import '../bloc/order_bloc.dart';
import '../../data/models/order_models.dart';
import '../../../../core/widgets/custom_button.dart';

class OrderListPage extends HookWidget {
  const OrderListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final isDark = themeMode == ThemeMode.dark;

    final textColor = isDark ? AppColors.white : AppColors.accent;
    final cardBgColor = isDark ? AppColors.darkSurface : AppColors.white;

    final bloc = context.read<OrderBloc>();

    var orders = useState(<OrderResponse>[]);

    useEffect(() {
      bloc.add(OrdersRequested());
      return null;
    }, const []);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        forceMaterialTransparency: true,
        elevation: 0,
        leading: Navigator.canPop(context)
            ? IconButton(
                icon: Icon(Icons.arrow_back, color: textColor),
                onPressed: () => Navigator.pop(context),
              )
            : null,
        title: Text(
          'My Orders',
          style: Inter.w7.copyWith(fontSize: 20.spMin, color: textColor),
        ),
      ),
      body: AppRefresher(
        onRefresh: () async {
          bloc.add(OrdersRequested());
          await Future.delayed(const Duration(milliseconds: 500));
        },
        child: BlocConsumer<OrderBloc, OrderState>(
          listener: (context, state) {
            if (state is OrderError) {
              AppSnackbar.error(state.message);
            } else if (state is OrderReviewSuccess) {
              AppSnackbar.success('Review submitted successfully');
            }
          },
          builder: (context, state) {
            if (state is OrderLoading && orders.value.isEmpty) {
              return Skeletonizer(
                child: ListView.builder(
                  padding: EdgeInsets.all(16.w),
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return _buildOrderItem(
                      context,
                      const OrderResponse(
                        id: 12345,
                        customerEmail: 'loading@example.com',
                        status: 'PROCESSING',
                        subtotal: 99.99,
                        platformCommission: 10.0,
                        vendorEarnings: 89.99,
                        shippingFee: 5.0,
                        total: 104.99,
                        items: [],
                      ),
                      isDark,
                      textColor,
                      cardBgColor,
                    );
                  },
                ),
              );
            }

            if (state is OrderError) {
              return _buildEmptyState();
            }

            if (state is OrderLoaded) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                orders.value = state.orders;
              });

              if (orders.value.isEmpty) {
                return _buildEmptyState();
              }

              return ListView.builder(
                padding: EdgeInsets.all(16.w),
                itemCount: orders.value.length,
                itemBuilder: (context, index) {
                  final order = orders.value[index];
                  return _buildOrderItem(
                    context,
                    order,
                    isDark,
                    textColor,
                    cardBgColor,
                  );
                },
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
              FontAwesomeIcons.receipt,
              size: 64.r,
              color: AppColors.textSecondary,
            ),
            SizedBox(height: 16.h),
            Text(
              'No orders found',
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

  Widget _buildOrderItem(
    BuildContext context,
    OrderResponse order,
    bool isDark,
    Color textColor,
    Color cardBgColor,
  ) {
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
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Order #${order.id}',
                style: Inter.w6.copyWith(fontSize: 14.spMin, color: textColor),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  order.status,
                  style: Inter.w6.copyWith(
                    fontSize: 12.spMin,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            '${order.items.length} Items • ₦${order.total.toStringAsFixed(2)}',
            style: Inter.w5.copyWith(
              fontSize: 14.spMin,
              color: textColor.withOpacity(0.6),
            ),
          ),
          if (order.items.isNotEmpty) ...[
            SizedBox(height: 12.h),
            ...order.items.map((item) {
              return Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item.productName,
                        style: Inter.w5.copyWith(fontSize: 14.spMin, color: textColor),
                      ),
                    ),
                    if (order.status == 'DELIVERED')
                      CustomButton(
                        text: 'Review',
                        onPressed: () => _showReviewDialog(context, item.id),
                        width: 80.w,
                        height: 28.h,
                        fontSize: 12.spMin,
                      ),
                  ],
                ),
              );
            }).toList(),
          ],
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Status: ${order.status}',
                style: Inter.w4.copyWith(
                  fontSize: 12.spMin,
                  color: textColor.withOpacity(0.4),
                ),
              ),
              if (order.status == 'PENDING')
                CustomButton(
                  text: 'Pay',
                  onPressed: () {
                    context.read<OrderBloc>().add(OrderPayRequested(order.id));
                  },
                  width: 80.w,
                  height: 32.h,
                ),
            ],
          ),
        ],
      ),
    );
  }

  void _showReviewDialog(BuildContext context, int orderItemId) {
    final commentController = TextEditingController();
    final rating = ValueNotifier<int>(5);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Leave a Review'),
        backgroundColor: AppColors.white,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Rating:'),
                ValueListenableBuilder<int>(
                  valueListenable: rating,
                  builder: (context, val, child) {
                    return DropdownButton<int>(
                      value: val,
                      items: [1, 2, 3, 4, 5].map((e) {
                        return DropdownMenuItem<int>(
                          value: e,
                          child: Text('$e Stars'),
                        );
                      }).toList(),
                      onChanged: (newVal) {
                        if (newVal != null) rating.value = newVal;
                      },
                    );
                  },
                ),
              ],
            ),
            SizedBox(height: 16.h),
            TextField(
              controller: commentController,
              decoration: const InputDecoration(
                labelText: 'Comment',
                hintText: 'Enter your comment',
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (commentController.text.isEmpty) {
                AppSnackbar.error('Comment is required');
                return;
              }
              final request = {
                'rating': rating.value,
                'comment': commentController.text,
              };
              context.read<OrderBloc>().add(
                    CreateReviewRequested(orderItemId, request),
                  );
              Navigator.pop(context);
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}
