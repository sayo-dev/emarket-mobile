import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_response.freezed.dart';
part 'product_response.g.dart';

@freezed
abstract class ProductResponse with _$ProductResponse {
  const factory ProductResponse({
    required int id,
    required String name,
    required String description,
    required double basePrice,
    required String productStatus,
    required String vendorId,
    required String categoryName,
    required List<VariantResponse> variants,
    @JsonKey(name: 'image_url') String? imageUrl,
    double? averageRating,
  }) = _ProductResponse;

  factory ProductResponse.fromJson(Map<String, dynamic> json) => _$ProductResponseFromJson(json);
}

@freezed
abstract class VariantResponse with _$VariantResponse {
  const factory VariantResponse({
    required int id,
    required String sku,
    required String name,
    required double priceModifier,
    required int stockQuantity,
    int? reservedQuantity,
  }) = _VariantResponse;

  factory VariantResponse.fromJson(Map<String, dynamic> json) => _$VariantResponseFromJson(json);
}
