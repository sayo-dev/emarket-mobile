// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductResponse _$ProductResponseFromJson(Map<String, dynamic> json) =>
    _ProductResponse(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      basePrice: (json['basePrice'] as num).toDouble(),
      productStatus: json['productStatus'] as String,
      vendorId: json['vendorId'] as String,
      categoryName: json['categoryName'] as String,
      variants: (json['variants'] as List<dynamic>)
          .map((e) => VariantResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      imageUrl: json['image_url'] as String?,
      averageRating: (json['averageRating'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$ProductResponseToJson(_ProductResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'basePrice': instance.basePrice,
      'productStatus': instance.productStatus,
      'vendorId': instance.vendorId,
      'categoryName': instance.categoryName,
      'variants': instance.variants,
      'image_url': instance.imageUrl,
      'averageRating': instance.averageRating,
    };

_VariantResponse _$VariantResponseFromJson(Map<String, dynamic> json) =>
    _VariantResponse(
      id: (json['id'] as num).toInt(),
      sku: json['sku'] as String,
      name: json['name'] as String,
      priceModifier: (json['priceModifier'] as num).toDouble(),
      stockQuantity: (json['stockQuantity'] as num).toInt(),
      reservedQuantity: (json['reservedQuantity'] as num?)?.toInt(),
    );

Map<String, dynamic> _$VariantResponseToJson(_VariantResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sku': instance.sku,
      'name': instance.name,
      'priceModifier': instance.priceModifier,
      'stockQuantity': instance.stockQuantity,
      'reservedQuantity': instance.reservedQuantity,
    };
