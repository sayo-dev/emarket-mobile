import 'package:emarket/core/utils/snackbar_utils.dart';
import 'package:emarket/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../shared/services/app_globals.dart';
import '../../../product/presentation/bloc/category_bloc.dart';
import '../../data/models/admin_models.dart';
import '../bloc/admin_bloc.dart';
import '../bloc/admin_event.dart';
import '../bloc/admin_state.dart';

class AdminPage extends HookWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final isDark = themeMode == ThemeMode.dark;
    final textColor = isDark ? AppColors.white : AppColors.accent;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
          'Admin Panel',
          style: Inter.w7.copyWith(fontSize: 20.spMin, color: textColor),
        ),
      ),
      body: BlocListener<AdminBloc, AdminState>(
        listener: (context, state) {
          if (state is AdminError) {
            AppSnackbar.error(state.message);
          } else if (state is AdminVendorOperationSuccess) {
            AppSnackbar.success(state.message);
            // Refresh vendors
            context.read<AdminBloc>().add(const AdminVendorsRequested());
          } else if (state is AdminCategoryOperationSuccess) {
            AppSnackbar.success(state.message);
            context.read<CategoryBloc>().add(CategoryRequested());
          }
        },
        child: Builder(
          builder: (context) {
            return GridView.count(
              padding: EdgeInsets.all(16.w),
              crossAxisCount: 2,
              crossAxisSpacing: 16.w,
              mainAxisSpacing: 16.h,
              children: [
                _buildDashboardCard(
                  context,
                  'Manage Vendors',
                  FontAwesomeIcons.usersGear,
                  () => _showVendorsBottomSheet(context),
                  textColor,
                ),
                _buildDashboardCard(
                  context,
                  'Manage Categories',
                  FontAwesomeIcons.tags,
                  () => _showCategoriesBottomSheet(context),
                  textColor,
                ),
                _buildDashboardCard(
                  context,
                  'Overdue Orders',
                  FontAwesomeIcons.clockRotateLeft,
                  () => _showOverdueOrdersBottomSheet(context),
                  textColor,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildDashboardCard(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
    Color textColor,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBgColor = isDark ? AppColors.darkSurface : AppColors.white;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: cardBgColor,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(icon, size: 40.r, color: AppColors.primary),
            SizedBox(height: 16.h),
            Text(
              title,
              style: Inter.w6.copyWith(fontSize: 16.spMin, color: textColor),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _showVendorsBottomSheet(BuildContext context) {
    final adminBloc = context.read<AdminBloc>();
    adminBloc.add(const AdminVendorsRequested());

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: adminBloc,
        child: Container(
          height: 600.h,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          padding: EdgeInsets.all(20.r),
          child: BlocBuilder<AdminBloc, AdminState>(
            builder: (context, state) {
              final isLoading = state is AdminLoading;
              final vendors = state is AdminVendorsLoaded ? state.vendors : [];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Manage Vendors',
                    style: Inter.w7.copyWith(fontSize: 20.spMin),
                  ),
                  SizedBox(height: 16.h),
                  Expanded(
                    child: Skeletonizer(
                      enabled: isLoading,
                      child: vendors.isEmpty && !isLoading
                          ? const Center(child: Text('No vendors found'))
                          : ListView.builder(
                              itemCount: isLoading ? 3 : vendors.length,
                              itemBuilder: (context, index) {
                                if (isLoading) {
                                  return ListTile(
                                    title: const Text(
                                      'Vendor Name Placeholder',
                                    ),
                                    subtitle: const Text('Email Placeholder'),
                                    trailing: CustomButton(
                                      text: 'Approve',
                                      onPressed: () {},
                                      width: 90.w,
                                      height: 36.h,
                                    ),
                                  );
                                }
                                final vendor = vendors[index];
                                return ListTile(
                                  title: Text(vendor.businessName),
                                  subtitle: Text(vendor.businessEmail),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (vendor.status == 'PENDING')
                                        CustomButton(
                                          text: 'Approve',
                                          fontSize: 8.spMin,
                                          onPressed: () {
                                            context.read<AdminBloc>().add(
                                              AdminApproveVendorRequested(
                                                vendor.id,
                                              ),
                                            );
                                          },
                                          backgroundColor: Colors.green,
                                          width: 90.w,
                                          height: 36.h,
                                        ),
                                      SizedBox(width: 8.w),
                                      if (vendor.status != 'SUSPENDED')
                                        CustomButton(
                                          text: 'Suspend',
                                          onPressed: () {
                                            context.read<AdminBloc>().add(
                                              AdminSuspendVendorRequested(
                                                vendor.id,
                                              ),
                                            );
                                          },
                                          backgroundColor: Colors.red,
                                          fontSize: 8.spMin,
                                          width: 90.w,
                                          height: 36.h,
                                        ),
                                    ],
                                  ),
                                );
                              },
                            ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _showCategoriesBottomSheet(BuildContext context) {
    final adminBloc = context.read<AdminBloc>();
    context.read<CategoryBloc>().add(CategoryRequested());

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => MultiBlocProvider(
        providers: [
          BlocProvider.value(value: adminBloc),
          BlocProvider.value(value: context.read<CategoryBloc>()),
        ],
        child: Container(
          height: 600.h,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          padding: EdgeInsets.all(20.r),
          child: BlocBuilder<CategoryBloc, CategoryState>(
            builder: (context, categoryState) {
              final isLoading = categoryState is CategoryLoading;
              final categories = categoryState is CategoryLoaded
                  ? categoryState.categories
                  : [];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Manage Categories',
                        style: Inter.w7.copyWith(fontSize: 20.spMin),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add, color: AppColors.primary),
                        onPressed: () => _showAddEditCategoryDialog(context),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  Expanded(
                    child: Skeletonizer(
                      enabled: isLoading,
                      child: categories.isEmpty && !isLoading
                          ? const Center(child: Text('No categories found'))
                          : ListView.builder(
                              itemCount: isLoading ? 3 : categories.length,
                              itemBuilder: (context, index) {
                                if (isLoading) {
                                  return const ListTile(
                                    title: Text('Category Name Placeholder'),
                                  );
                                }
                                final category = categories[index];
                                final categoryId = category['id'] as int;
                                final categoryName = category['name'] as String;

                                return ListTile(
                                  title: Text(categoryName),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(
                                          Icons.edit,
                                          color: Colors.blue,
                                        ),
                                        onPressed: () =>
                                            _showAddEditCategoryDialog(
                                              context,
                                              id: categoryId,
                                              name: categoryName,
                                            ),
                                      ),
                                      IconButton(
                                        icon: const Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                        ),
                                        onPressed: () {
                                          _showDeleteConfirmationDialog(
                                            context,
                                            categoryId,
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _showAddEditCategoryDialog(
    BuildContext context, {
    int? id,
    String? name,
  }) {
    final controller = TextEditingController(text: name);
    final isEdit = id != null;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEdit ? 'Edit Category' : 'Add Category'),
        backgroundColor: AppColors.white,
        content: CustomTextField(
          label: 'Category Name',
          hintText: 'Enter category name',
          controller: controller,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.isEmpty) {
                AppSnackbar.error('Name is required');
                return;
              }
              final request = CreateCategoryRequest(name: controller.text);
              if (isEdit) {
                context.read<AdminBloc>().add(
                  AdminUpdateCategoryRequested(id, request),
                );
              } else {
                context.read<AdminBloc>().add(
                  AdminCreateCategoryRequested(request),
                );
              }
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmationDialog(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Category'),
        content: const Text('Are you sure you want to delete this category?'),
        backgroundColor: AppColors.white,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<AdminBloc>().add(AdminDeleteCategoryRequested(id));
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showOverdueOrdersBottomSheet(BuildContext context) {
    final adminBloc = context.read<AdminBloc>();
    adminBloc.add(AdminOverdueOrdersRequested());

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: adminBloc,
        child: Container(
          height: 600.h,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          padding: EdgeInsets.all(20.r),
          child: BlocBuilder<AdminBloc, AdminState>(
            builder: (context, state) {
              final isLoading = state is AdminLoading;
              final orders = state is AdminOverdueOrdersLoaded
                  ? state.orders
                  : [];

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40.w,
                      height: 4.h,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Overdue Orders',
                    style: Inter.w7.copyWith(fontSize: 20.spMin),
                  ),
                  SizedBox(height: 16.h),
                  Expanded(
                    child: Skeletonizer(
                      enabled: isLoading,
                      child: orders.isEmpty && !isLoading
                          ? const Center(child: Text('No overdue orders found'))
                          : ListView.builder(
                              itemCount: isLoading ? 3 : orders.length,
                              itemBuilder: (context, index) {
                                if (isLoading) {
                                  return const ListTile(
                                    title: Text('Order ID Placeholder'),
                                    subtitle: Text('Date Placeholder'),
                                    trailing: Text('Status'),
                                  );
                                }
                                final order = orders[index];
                                return ListTile(
                                  title: Text('Order #${order.id}'),
                                  subtitle: Text(order.createdAt),
                                  trailing: Text(
                                    order.status,
                                    style: TextStyle(
                                      color: order.status == 'OVERDUE'
                                          ? Colors.red
                                          : Colors.orange,
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
