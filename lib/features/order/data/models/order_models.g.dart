// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderResponse _$OrderResponseFromJson(Map<String, dynamic> json) =>
    _OrderResponse(
      id: (json['id'] as num).toInt(),
      customerEmail: json['customerEmail'] as String,
      status: json['status'] as String,
      subtotal: (json['subtotal'] as num).toDouble(),
      platformCommission: (json['platformCommission'] as num).toDouble(),
      vendorEarnings: (json['vendorEarnings'] as num).toDouble(),
      shippingFee: (json['shippingFee'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      items: (json['items'] as List<dynamic>)
          .map((e) => OrderItemResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      shippingInfo: json['shippingInfo'] == null
          ? null
          : ShippingInfoResponse.fromJson(
              json['shippingInfo'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$OrderResponseToJson(_OrderResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerEmail': instance.customerEmail,
      'status': instance.status,
      'subtotal': instance.subtotal,
      'platformCommission': instance.platformCommission,
      'vendorEarnings': instance.vendorEarnings,
      'shippingFee': instance.shippingFee,
      'total': instance.total,
      'items': instance.items,
      'shippingInfo': instance.shippingInfo,
    };

_ShippingInfoResponse _$ShippingInfoResponseFromJson(
  Map<String, dynamic> json,
) => _ShippingInfoResponse(
  recipientName: json['recipientName'] as String?,
  address: json['address'] as String?,
  city: json['city'] as String?,
  state: json['state'] as String?,
  postalCode: json['postalCode'] as String?,
  trackingNumber: json['trackingNumber'] as String?,
  courier: json['courier'] as String?,
  estimatedDeliveryAt: json['estimatedDeliveryAt'] as String?,
  actualDeliveryAt: json['actualDeliveryAt'] as String?,
);

Map<String, dynamic> _$ShippingInfoResponseToJson(
  _ShippingInfoResponse instance,
) => <String, dynamic>{
  'recipientName': instance.recipientName,
  'address': instance.address,
  'city': instance.city,
  'state': instance.state,
  'postalCode': instance.postalCode,
  'trackingNumber': instance.trackingNumber,
  'courier': instance.courier,
  'estimatedDeliveryAt': instance.estimatedDeliveryAt,
  'actualDeliveryAt': instance.actualDeliveryAt,
};
