import 'package:injectable/injectable.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/resources/configs/api_endpoints.dart';
import 'models/order_models.dart';

@lazySingleton
class OrderDataSource {
  final ApiClient _apiClient;

  OrderDataSource(this._apiClient);

  Future<List<OrderResponse>> getCustomerOrders() async {
    final response = await _apiClient.get(ApiEndpoints.orders);
    final List<dynamic> data = response.data['data'];
    return data.map((json) => OrderResponse.fromJson(json)).toList();
  }

  Future<void> requestCancellation(int orderId) async {
    await _apiClient.post('${ApiEndpoints.orders}/$orderId/cancel');
  }

  Future<void> markOrderAsPaid(int orderId) async {
    await _apiClient.post('${ApiEndpoints.orders}/$orderId/pay');
  }

  Future<void> createReview(int orderItemId, Map<String, dynamic> request) async {
    await _apiClient.post('/reviews/order-item/$orderItemId', data: request);
  }
}
