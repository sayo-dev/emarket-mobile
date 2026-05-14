import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../vendor/data/models/vendor_models.dart' show OrderItemResponse;

part 'order_models.freezed.dart';
part 'order_models.g.dart';

@freezed
abstract class OrderResponse with _$OrderResponse {
  const factory OrderResponse({
    required int id,
    required String customerEmail,
    required String status,
    required double subtotal,
    required double platformCommission,
    required double vendorEarnings,
    required double shippingFee,
    required double total,
    required List<OrderItemResponse> items,
    ShippingInfoResponse? shippingInfo,
  }) = _OrderResponse;

  factory OrderResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderResponseFromJson(json);
}

@freezed
abstract class ShippingInfoResponse with _$ShippingInfoResponse {
  const factory ShippingInfoResponse({
    String? recipientName,
    String? address,
    String? city,
    String? state,
    String? postalCode,
    String? trackingNumber,
    String? courier,
    String? estimatedDeliveryAt,
    String? actualDeliveryAt,
  }) = _ShippingInfoResponse;

  factory ShippingInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$ShippingInfoResponseFromJson(json);
}
