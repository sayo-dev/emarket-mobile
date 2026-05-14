import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_models.freezed.dart';
part 'cart_models.g.dart';

@freezed
abstract class CartResponse with _$CartResponse {
  const factory CartResponse({
    required int id,
    required List<CartItemResponse> items,
    required double subtotal,
  }) = _CartResponse;

  factory CartResponse.fromJson(Map<String, dynamic> json) =>
      _$CartResponseFromJson(json);
}

@freezed
abstract class CartItemResponse with _$CartItemResponse {
  const factory CartItemResponse({
    required int id,
    required String variantName,
    String? sku,
    required double price,
    required int quantity,
    required double total,
  }) = _CartItemResponse;

  factory CartItemResponse.fromJson(Map<String, dynamic> json) =>
      _$CartItemResponseFromJson(json);
}
