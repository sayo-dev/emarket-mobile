// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartResponse _$CartResponseFromJson(Map<String, dynamic> json) =>
    _CartResponse(
      id: (json['id'] as num).toInt(),
      items: (json['items'] as List<dynamic>)
          .map((e) => CartItemResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      subtotal: (json['subtotal'] as num).toDouble(),
    );

Map<String, dynamic> _$CartResponseToJson(_CartResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'items': instance.items,
      'subtotal': instance.subtotal,
    };

_CartItemResponse _$CartItemResponseFromJson(Map<String, dynamic> json) =>
    _CartItemResponse(
      id: (json['id'] as num).toInt(),
      variantName: json['variantName'] as String,
      sku: json['sku'] as String?,
      price: (json['price'] as num).toDouble(),
      quantity: (json['quantity'] as num).toInt(),
      total: (json['total'] as num).toDouble(),
    );

Map<String, dynamic> _$CartItemResponseToJson(_CartItemResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'variantName': instance.variantName,
      'sku': instance.sku,
      'price': instance.price,
      'quantity': instance.quantity,
      'total': instance.total,
    };
