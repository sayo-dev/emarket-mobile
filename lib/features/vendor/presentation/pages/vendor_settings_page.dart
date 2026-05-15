import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../../../core/theme/theme.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/utils/snackbar_utils.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../shared/services/app_globals.dart';
import '../../../../shared/services/loading_service.dart';
import '../../data/models/vendor_models.dart';
import '../bloc/vendor_settings_bloc.dart';
import '../bloc/vendor_settings_event.dart';
import '../bloc/vendor_settings_state.dart';

class VendorSettingsPage extends HookWidget {
  const VendorSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = useValueListenable(sl<AppGlobals>().themeMode);
    final isDark = themeMode == ThemeMode.dark;
    final textColor = isDark ? AppColors.white : AppColors.accent;

    final businessNameController = useTextEditingController();
    final phoneController = useTextEditingController();
    final bankNameController = useTextEditingController();
    final bankAccountController = useTextEditingController();
    final inviteEmailController = useTextEditingController();
    final storeImage = useState<String?>(null);

    useEffect(() {
      // Fetch initial data
      context.read<VendorSettingsBloc>().add(VendorEarningsRequested());
      return null;
    }, []);

    return BlocListener<VendorSettingsBloc, VendorSettingsState>(
      listener: (context, state) {
        if (state is VendorSettingsLoading) {
          sl<LoadingService>().show();
        } else {
          sl<LoadingService>().hide();
        }

        if (state is VendorProfileUpdateSuccess) {
          AppSnackbar.success('Store profile updated successfully');
        } else if (state is VendorInviteSuccess) {
          AppSnackbar.success('Invitation sent successfully');
          inviteEmailController.clear();
        } else if (state is VendorSettingsError) {
          AppSnackbar.error(state.message);
        } else if (state is VendorEarningsLoaded) {
          // Pre-populate fields if available
          businessNameController.text = state.earnings.businessName;
          phoneController.text = state.earnings.phone;
          bankNameController.text = state.earnings.bankName ?? '';
          bankAccountController.text = state.earnings.bankAccountNumber ?? '';
        }
      },
      child: Scaffold(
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
            'Vendor Settings',
            style: Inter.w7.copyWith(fontSize: 20.spMin, color: textColor),
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle(textColor, 'Store Profile'),
              SizedBox(height: 12.h),
              
              // Store Logo
              Center(
                child: Stack(
                  children: [
                    Container(
                      height: 100.r,
                      width: 100.r,
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : AppColors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.primary.withOpacity(0.2),
                        ),
                        image: storeImage.value != null
                            ? storeImage.value!.startsWith('http')
                                ? DecorationImage(
                                    image: NetworkImage(storeImage.value!),
                                    fit: BoxFit.cover,
                                  )
                                : DecorationImage(
                                    image: FileImage(File(storeImage.value!)),
                                    fit: BoxFit.cover,
                                  )
                            : null,
                      ),
                      child: storeImage.value == null
                          ? Center(
                              child: FaIcon(
                                FontAwesomeIcons.store,
                                size: 40.r,
                                color: AppColors.primary,
                              ),
                            )
                          : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: () async {
                          final picker = ImagePicker();
                          final pickedFile = await picker.pickImage(
                            source: ImageSource.gallery,
                          );
                          if (pickedFile != null) {
                            storeImage.value = pickedFile.path;
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.all(8.r),
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            storeImage.value == null
                                ? Icons.add
                                : Icons.edit,
                            size: 16.r,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    if (storeImage.value != null)
                      Positioned(
                        top: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () {
                            storeImage.value = null;
                          },
                          child: Container(
                            padding: EdgeInsets.all(4.r),
                            decoration: const BoxDecoration(
                              color: Colors.redAccent,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.close,
                              size: 12.r,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 16.h),
              
              CustomTextField(
                label: 'Business Name',
                hintText: 'Enter business name',
                controller: businessNameController,
              ),
              SizedBox(height: 12.h),
              CustomTextField(
                label: 'Phone Number',
                hintText: 'Enter phone number',
                controller: phoneController,
              ),
              SizedBox(height: 12.h),
              CustomTextField(
                label: 'Bank Name',
                hintText: 'Enter bank name',
                controller: bankNameController,
              ),
              SizedBox(height: 12.h),
              CustomTextField(
                label: 'Bank Account Number',
                hintText: 'Enter account number',
                controller: bankAccountController,
              ),
              SizedBox(height: 16.h),
              CustomButton(
                text: 'Update Profile',
                onPressed: () {
                  final request = UpdateVendorProfileRequest(
                    businessName: businessNameController.text,
                    phone: phoneController.text,
                    bankAccountNumber: bankAccountController.text,
                    bankName: bankNameController.text,
                  );
                  context.read<VendorSettingsBloc>().add(
                    VendorProfileUpdateRequested(request),
                  );
                },
              ),
              SizedBox(height: 32.h),

              _buildSectionTitle(textColor, 'Finance'),
              SizedBox(height: 12.h),
              BlocBuilder<VendorSettingsBloc, VendorSettingsState>(
                builder: (context, state) {
                  double totalEarnings = 0.0;
                  if (state is VendorEarningsLoaded) {
                    totalEarnings = state.earnings.totalEarnings;
                  }
                  return Container(
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkSurface : AppColors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: AppColors.primary.withOpacity(0.2),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Earnings',
                          style: Inter.w5.copyWith(
                            fontSize: 16.spMin,
                            color: textColor,
                          ),
                        ),
                        Text(
                          '₦${totalEarnings.toStringAsFixed(2)}',
                          style: Inter.w7.copyWith(
                            fontSize: 18.spMin,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: 12.h),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: 'Revenue Report',
                      onPressed: () {
                        context.read<VendorSettingsBloc>().add(
                          VendorRevenueReportRequested(),
                        );
                        _showRevenueReportBottomSheet(context);
                      },
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      textColor: AppColors.primary,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: CustomButton(
                      text: 'Payout History',
                      onPressed: () {
                        context.read<VendorSettingsBloc>().add(
                          VendorPayoutsRequested(),
                        );
                        _showPayoutHistoryBottomSheet(context);
                      },
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      textColor: AppColors.primary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32.h),

              _buildSectionTitle(textColor, 'Team'),
              SizedBox(height: 12.h),
              CustomTextField(
                label: 'Invite Staff',
                hintText: 'Enter email address',
                icon: FontAwesomeIcons.envelope,
                controller: inviteEmailController,
              ),
              SizedBox(height: 12.h),
              CustomButton(
                text: 'Send Invitation',
                onPressed: () {
                  if (inviteEmailController.text.isNotEmpty) {
                    context.read<VendorSettingsBloc>().add(
                      VendorInviteRequested(inviteEmailController.text),
                    );
                  } else {
                    AppSnackbar.error('Please enter an email address');
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(Color textColor, String title) {
    return Text(
      title,
      style: Inter.w7.copyWith(fontSize: 18.spMin, color: textColor),
    );
  }

  void _showRevenueReportBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: context.read<VendorSettingsBloc>(),
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          padding: EdgeInsets.all(16.w),
          child: BlocBuilder<VendorSettingsBloc, VendorSettingsState>(
            builder: (context, state) {
              bool isLoading = state is! VendorRevenueReportLoaded;
              RevenueReportResponse report;

              if (state is VendorRevenueReportLoaded) {
                report = state.report;
              } else {
                report = const RevenueReportResponse(
                  totalRevenue: 150000.0,
                  totalCommissionPaid: 15000.0,
                  totalPayoutReceived: 135000.0,
                  breakdown: [
                    MonthlyBreakdown(
                      month: 'January',
                      revenue: 40000.0,
                      commission: 4000.0,
                      payout: 36000.0,
                    ),
                    MonthlyBreakdown(
                      month: 'February',
                      revenue: 60000.0,
                      commission: 6000.0,
                      payout: 54000.0,
                    ),
                    MonthlyBreakdown(
                      month: 'March',
                      revenue: 50000.0,
                      commission: 5000.0,
                      payout: 45000.0,
                    ),
                  ],
                );
              }

              final isDark = Theme.of(context).brightness == Brightness.dark;

              return Column(
                mainAxisSize: MainAxisSize.min,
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
                    'Revenue Report',
                    style: Inter.w7.copyWith(fontSize: 22.spMin),
                  ),
                  SizedBox(height: 16.h),
                  Skeletonizer(
                    enabled: isLoading,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.maxFinite,
                          padding: EdgeInsets.all(16.r),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppColors.primary, Color(0xFF6B4EFF)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16.r),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Total Revenue',
                                style: Inter.w5.copyWith(
                                  fontSize: 14.spMin,
                                  color: Colors.white.withOpacity(0.8),
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                '₦${report.totalRevenue.toStringAsFixed(2)}',
                                style: Inter.w7.copyWith(
                                  fontSize: 28.spMin,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Commission',
                                        style: Inter.w4.copyWith(
                                          fontSize: 12.spMin,
                                          color: Colors.white.withOpacity(0.6),
                                        ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        '₦${report.totalCommissionPaid.toStringAsFixed(2)}',
                                        style: Inter.w6.copyWith(
                                          fontSize: 16.spMin,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Payout',
                                        style: Inter.w4.copyWith(
                                          fontSize: 12.spMin,
                                          color: Colors.white.withOpacity(0.6),
                                        ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        '₦${report.totalPayoutReceived.toStringAsFixed(2)}',
                                        style: Inter.w6.copyWith(
                                          fontSize: 16.spMin,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 24.h),

                        // Chart or Trend (Simple Bars)
                        Text(
                          'Revenue Trend',
                          style: Inter.w7.copyWith(fontSize: 16.spMin),
                        ),
                        SizedBox(height: 12.h),
                        Container(
                          height: 100.h,
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: report.breakdown.map((b) {
                              double maxRev = report.breakdown
                                  .map((e) => e.revenue)
                                  .reduce((a, b) => a > b ? a : b);
                              double heightFactor = maxRev > 0
                                  ? b.revenue / maxRev
                                  : 0;
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    width: 30.w,
                                    height: (80.h * heightFactor).clamp(
                                      5.h,
                                      80.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(4.r),
                                    ),
                                    child: Align(
                                      alignment: Alignment.bottomCenter,
                                      child: Container(
                                        width: 15.w,
                                        height: (80.h * heightFactor * 0.8)
                                            .clamp(2.h, 80.h),
                                        decoration: BoxDecoration(
                                          color: AppColors.primary,
                                          borderRadius: BorderRadius.circular(
                                            2.r,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    b.month.substring(0, 3),
                                    style: Inter.w5.copyWith(
                                      fontSize: 12.spMin,
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                        SizedBox(height: 24.h),

                        // Monthly Breakdown List
                        Text(
                          'Monthly Breakdown',
                          style: Inter.w7.copyWith(fontSize: 16.spMin),
                        ),
                        SizedBox(height: 12.h),
                        SizedBox(
                          height: 200.h,
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: report.breakdown.length,
                            itemBuilder: (context, index) {
                              final b = report.breakdown[index];
                              return Container(
                                margin: EdgeInsets.only(bottom: 8.h),
                                padding: EdgeInsets.all(12.r),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? AppColors.darkSurface
                                      : Colors.grey[100],
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          b.month,
                                          style: Inter.w6.copyWith(
                                            fontSize: 14.spMin,
                                          ),
                                        ),
                                        SizedBox(height: 2.h),
                                        Text(
                                          'Rev: ₦${b.revenue.toStringAsFixed(2)}',
                                          style: Inter.w4.copyWith(
                                            fontSize: 12.spMin,
                                            color: Colors.grey[600],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          'Payout: ₦${b.payout.toStringAsFixed(2)}',
                                          style: Inter.w7.copyWith(
                                            fontSize: 14.spMin,
                                            color: AppColors.primary,
                                          ),
                                        ),
                                        SizedBox(height: 2.h),
                                        Text(
                                          'Com: ₦${b.commission.toStringAsFixed(2)}',
                                          style: Inter.w4.copyWith(
                                            fontSize: 12.spMin,
                                            color: Colors.grey[600],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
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

  void _showPayoutHistoryBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: context.read<VendorSettingsBloc>(),
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          padding: EdgeInsets.all(16.w),
          child: BlocBuilder<VendorSettingsBloc, VendorSettingsState>(
            builder: (context, state) {
              bool isLoading = state is! VendorPayoutsLoaded;
              List<PayoutResponse> payouts;

              if (state is VendorPayoutsLoaded) {
                payouts = state.payouts;
              } else {
                payouts = [
                  const PayoutResponse(
                    id: 1,
                    amount: 50000.0,
                    status: 'PROCESSED',
                    reference: 'REF1',
                    processedAt: '2026-05-14',
                  ),
                  const PayoutResponse(
                    id: 2,
                    amount: 50000.0,
                    status: 'PROCESSED',
                    reference: 'REF2',
                    processedAt: '2026-05-14',
                  ),
                  const PayoutResponse(
                    id: 3,
                    amount: 50000.0,
                    status: 'PROCESSED',
                    reference: 'REF3',
                    processedAt: '2026-05-14',
                  ),
                ];
              }

              return Column(
                mainAxisSize: MainAxisSize.min,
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
                    'Payout History',
                    style: Inter.w7.copyWith(fontSize: 20.spMin),
                  ),
                  SizedBox(height: 16.h),
                  Skeletonizer(
                    enabled: isLoading,
                    child: payouts.isEmpty
                        ? Center(
                            child: Padding(
                              padding: EdgeInsets.all(32.r),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    FontAwesomeIcons.receipt,
                                    size: 48.spMin,
                                    color: Colors.grey[400],
                                  ),
                                  SizedBox(height: 16.h),
                                  Text(
                                    'No payout',
                                    style: Inter.w5.copyWith(
                                      fontSize: 16.spMin,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : SizedBox(
                            height: 300.h,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: payouts.length,
                              itemBuilder: (context, index) {
                                final payout = payouts[index];
                                return ListTile(
                                  title: Text('₦${payout.amount}'),
                                  subtitle: Text(payout.processedAt),
                                  trailing: Text(payout.status),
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
