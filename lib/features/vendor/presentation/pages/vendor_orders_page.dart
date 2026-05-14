import 'package:emarket/features/vendor/data/models/vendor_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../core/widgets/app_refresher.dart';
import '../bloc/vendor_order_bloc.dart';

class VendorOrdersPage extends HookWidget {
  const VendorOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<VendorOrderBloc>();
    var items = useState(<OrderItemResponse>[]);

    useEffect(() {
      bloc.add(VendorOrdersRequested());
      return null;
    }, const []);

    Future<void> handleShipItem(int itemId) async {
      final trackingController = TextEditingController();
      final courierController = TextEditingController();
      final result = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Ship Item'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: trackingController,
                decoration: const InputDecoration(labelText: 'Tracking Number'),
              ),
              SizedBox(height: 16.h),
              TextField(
                controller: courierController,
                decoration: const InputDecoration(labelText: 'Courier'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Ship'),
            ),
          ],
        ),
      );

      if (result == true) {
        bloc.add(
          VendorOrderMarkShipped(
            itemId,
            trackingController.text,
            courierController.text,
          ),
        );
        AppSnackbar.success('Processing shipping...');
      }
    }

    Future<void> handleMarkDelivered(int itemId) async {
      bloc.add(VendorOrderMarkDelivered(itemId));
      AppSnackbar.success('Processing delivery...');
    }

    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text('My Orders', style: Inter.w6.copyWith(fontSize: 18.spMin)),
      ),
      body: AppRefresher(
        onRefresh: () async {
          bloc.add(VendorOrdersRequested());
          await Future.delayed(const Duration(milliseconds: 500));
        },
        child: BlocConsumer<VendorOrderBloc, VendorOrderState>(
          listener: (context, state) {
            if (state is VendorOrderError) {
              AppSnackbar.error(state.message);
            }
          },
          builder: (context, state) {
            if (state is VendorOrderInitial ||
                state is VendorOrderLoading && items.value.isEmpty) {
              return Skeletonizer(
                child: ListView.builder(
                  itemCount: 5,
                  padding: EdgeInsets.all(16.w),
                  itemBuilder: (context, index) {
                    return _buildOrderCard(
                      const OrderItemResponse(
                        id: 0,
                        productId: 0,
                        productName: 'Loading Product Name',
                        quantity: 0,
                        unitPrice: 0.0,
                        itemStatus: 'ACtive',
                      ),
                      handleShipItem,
                      handleMarkDelivered,
                    );
                  },
                ),
              );
            }

            if (state is VendorOrderError) {
              return _buildEmptyState();
            }

            if (state is VendorOrderLoaded) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                items.value = state.orders;
              });
              if (items.value.isEmpty) {
                return _buildEmptyState();
              }
              return ListView.builder(
                itemCount: items.value.length,
                padding: EdgeInsets.all(16.w),
                itemBuilder: (context, index) {
                  final item = items.value[index];
                  return _buildOrderCard(
                    item,
                    handleShipItem,
                    handleMarkDelivered,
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

  Card _buildOrderCard(
    OrderItemResponse item,
    Future<void> Function(int itemId) handleShipItem,
    Future<void> Function(int itemId) handleMarkDelivered,
  ) {
    return Card(
      margin: EdgeInsets.only(bottom: 12.h),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    item.productName,
                    style: Inter.w6.copyWith(fontSize: 16.spMin),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    item.itemStatus,
                    style: Inter.w6.copyWith(
                      fontSize: 12.spMin,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            if (item.sku != null) ...[
              Text(
                'SKU: ${item.sku}',
                style: Inter.w4.copyWith(fontSize: 14.spMin),
              ),
              SizedBox(height: 4.h),
            ],
            Text(
              'Quantity: ${item.quantity}',
              style: Inter.w4.copyWith(fontSize: 14.spMin),
            ),
            SizedBox(height: 4.h),
            Text(
              'Unit Price: ₦${item.unitPrice.toStringAsFixed(2)}',
              style: Inter.w4.copyWith(fontSize: 14.spMin),
            ),
            if (item.itemStatus != 'DELIVERED') ...[
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (item.itemStatus == 'PENDING' ||
                      item.itemStatus == 'PROCESSING')
                    ElevatedButton(
                      onPressed: () => handleShipItem(item.id),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        minimumSize: Size(100.w, 36.h),
                      ),
                      child: const Text('Ship Item'),
                    ),
                  if (item.itemStatus == 'SHIPPED')
                    ElevatedButton(
                      onPressed: () => handleMarkDelivered(item.id),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.success,
                        foregroundColor: Colors.white,
                        minimumSize: Size(100.w, 36.h),
                      ),
                      child: const Text('Mark Delivered'),
                    ),
                ],
              ),
            ],
          ],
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
            Icon(
              Icons.receipt_long_outlined,
              size: 64.r,
              color: AppColors.textSecondary,
            ),
            SizedBox(height: 16.h),
            Text(
              'No orders found.',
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
}
