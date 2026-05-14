import 'package:injectable/injectable.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/resources/configs/api_endpoints.dart';
import 'models/cart_models.dart';

@lazySingleton
class CartDataSource {
  final ApiClient _apiClient;

  CartDataSource(this._apiClient);

  Future<CartResponse> getCart() async {
    final response = await _apiClient.get(ApiEndpoints.cart);
    return CartResponse.fromJson(response.data['data']);
  }

  Future<void> addToCart(int variantId, int quantity) async {
    await _apiClient.post(ApiEndpoints.addToCart, data: {
      'variantId': variantId,
      'quantity': quantity,
    });
  }

  Future<void> updateCartItemQuantity(int itemId, int quantity) async {
    await _apiClient.put('${ApiEndpoints.cartItems}/$itemId', data: {
      'quantity': quantity,
    });
  }

  Future<void> removeCartItem(int itemId) async {
    await _apiClient.delete('${ApiEndpoints.cartItems}/$itemId');
  }

  Future<void> checkout() async {
    await _apiClient.post(ApiEndpoints.checkoutCart);
  }
}
