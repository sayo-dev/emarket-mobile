import 'package:freezed_annotation/freezed_annotation.dart';

part 'vendor_models.freezed.dart';
part 'vendor_models.g.dart';

@freezed
abstract class VendorResponse with _$VendorResponse {
  const factory VendorResponse({
    required String id,
    required String businessName,
    required String businessEmail,
    required String phone,
    String? bankAccountNumber,
    String? bankName,
    required String status,
    required double totalEarnings,
  }) = _VendorResponse;

  factory VendorResponse.fromJson(Map<String, dynamic> json) =>
      _$VendorResponseFromJson(json);
}

@freezed
abstract class PayoutResponse with _$PayoutResponse {
  const factory PayoutResponse({
    required int id,
    required double amount,
    required String status,
    required String reference,
    required String processedAt,
  }) = _PayoutResponse;

  factory PayoutResponse.fromJson(Map<String, dynamic> json) =>
      _$PayoutResponseFromJson(json);
}

@freezed
abstract class RevenueReportResponse with _$RevenueReportResponse {
  const factory RevenueReportResponse({
    required double totalRevenue,
    required double totalCommissionPaid,
    required double totalPayoutReceived,
    required List<MonthlyBreakdown> breakdown,
  }) = _RevenueReportResponse;

  factory RevenueReportResponse.fromJson(Map<String, dynamic> json) =>
      _$RevenueReportResponseFromJson(json);
}

@freezed
abstract class MonthlyBreakdown with _$MonthlyBreakdown {
  const factory MonthlyBreakdown({
    required String month,
    required double revenue,
    required double commission,
    required double payout,
  }) = _MonthlyBreakdown;

  factory MonthlyBreakdown.fromJson(Map<String, dynamic> json) =>
      _$MonthlyBreakdownFromJson(json);
}

@freezed
abstract class OrderItemResponse with _$OrderItemResponse {
  const factory OrderItemResponse({
    required int id,
    required int productId,
    required String productName,
    String? sku,
    required int quantity,
    required double unitPrice,
    required String itemStatus,
    String? shippedAt,
    String? deliveredAt,
  }) = _OrderItemResponse;

  factory OrderItemResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderItemResponseFromJson(json);
}

@freezed
abstract class UpdateVendorProfileRequest with _$UpdateVendorProfileRequest {
  const factory UpdateVendorProfileRequest({
    required String businessName,
    required String phone,
    required String bankAccountNumber,
    required String bankName,
  }) = _UpdateVendorProfileRequest;

  factory UpdateVendorProfileRequest.fromJson(Map<String, dynamic> json) =>
      _$UpdateVendorProfileRequestFromJson(json);
}
