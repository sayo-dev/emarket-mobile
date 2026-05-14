// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VendorResponse _$VendorResponseFromJson(Map<String, dynamic> json) =>
    _VendorResponse(
      id: json['id'] as String,
      businessName: json['businessName'] as String,
      businessEmail: json['businessEmail'] as String,
      phone: json['phone'] as String,
      bankAccountNumber: json['bankAccountNumber'] as String?,
      bankName: json['bankName'] as String?,
      status: json['status'] as String,
      totalEarnings: (json['totalEarnings'] as num).toDouble(),
    );

Map<String, dynamic> _$VendorResponseToJson(_VendorResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'businessName': instance.businessName,
      'businessEmail': instance.businessEmail,
      'phone': instance.phone,
      'bankAccountNumber': instance.bankAccountNumber,
      'bankName': instance.bankName,
      'status': instance.status,
      'totalEarnings': instance.totalEarnings,
    };

_PayoutResponse _$PayoutResponseFromJson(Map<String, dynamic> json) =>
    _PayoutResponse(
      id: (json['id'] as num).toInt(),
      amount: (json['amount'] as num).toDouble(),
      status: json['status'] as String,
      reference: json['reference'] as String,
      processedAt: json['processedAt'] as String,
    );

Map<String, dynamic> _$PayoutResponseToJson(_PayoutResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amount': instance.amount,
      'status': instance.status,
      'reference': instance.reference,
      'processedAt': instance.processedAt,
    };

_RevenueReportResponse _$RevenueReportResponseFromJson(
  Map<String, dynamic> json,
) => _RevenueReportResponse(
  totalRevenue: (json['totalRevenue'] as num).toDouble(),
  totalCommissionPaid: (json['totalCommissionPaid'] as num).toDouble(),
  totalPayoutReceived: (json['totalPayoutReceived'] as num).toDouble(),
  breakdown: (json['breakdown'] as List<dynamic>)
      .map((e) => MonthlyBreakdown.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$RevenueReportResponseToJson(
  _RevenueReportResponse instance,
) => <String, dynamic>{
  'totalRevenue': instance.totalRevenue,
  'totalCommissionPaid': instance.totalCommissionPaid,
  'totalPayoutReceived': instance.totalPayoutReceived,
  'breakdown': instance.breakdown,
};

_MonthlyBreakdown _$MonthlyBreakdownFromJson(Map<String, dynamic> json) =>
    _MonthlyBreakdown(
      month: json['month'] as String,
      revenue: (json['revenue'] as num).toDouble(),
      commission: (json['commission'] as num).toDouble(),
      payout: (json['payout'] as num).toDouble(),
    );

Map<String, dynamic> _$MonthlyBreakdownToJson(_MonthlyBreakdown instance) =>
    <String, dynamic>{
      'month': instance.month,
      'revenue': instance.revenue,
      'commission': instance.commission,
      'payout': instance.payout,
    };

_OrderItemResponse _$OrderItemResponseFromJson(Map<String, dynamic> json) =>
    _OrderItemResponse(
      id: (json['id'] as num).toInt(),
      productId: (json['productId'] as num).toInt(),
      productName: json['productName'] as String,
      sku: json['sku'] as String?,
      quantity: (json['quantity'] as num).toInt(),
      unitPrice: (json['unitPrice'] as num).toDouble(),
      itemStatus: json['itemStatus'] as String,
      shippedAt: json['shippedAt'] as String?,
      deliveredAt: json['deliveredAt'] as String?,
    );

Map<String, dynamic> _$OrderItemResponseToJson(_OrderItemResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'productName': instance.productName,
      'sku': instance.sku,
      'quantity': instance.quantity,
      'unitPrice': instance.unitPrice,
      'itemStatus': instance.itemStatus,
      'shippedAt': instance.shippedAt,
      'deliveredAt': instance.deliveredAt,
    };

_UpdateVendorProfileRequest _$UpdateVendorProfileRequestFromJson(
  Map<String, dynamic> json,
) => _UpdateVendorProfileRequest(
  businessName: json['businessName'] as String,
  phone: json['phone'] as String,
  bankAccountNumber: json['bankAccountNumber'] as String,
  bankName: json['bankName'] as String,
);

Map<String, dynamic> _$UpdateVendorProfileRequestToJson(
  _UpdateVendorProfileRequest instance,
) => <String, dynamic>{
  'businessName': instance.businessName,
  'phone': instance.phone,
  'bankAccountNumber': instance.bankAccountNumber,
  'bankName': instance.bankName,
};
