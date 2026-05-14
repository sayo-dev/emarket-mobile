import 'package:dio/dio.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/resources/configs/api_endpoints.dart';
import '../../product/data/models/product_response.dart';
import 'models/vendor_models.dart';

import 'package:injectable/injectable.dart';

@lazySingleton
class VendorDataSource {
  final ApiClient _apiClient;

  VendorDataSource(this._apiClient);

  Future<VendorResponse> getEarningsSummary() async {
    final response = await _apiClient.get(ApiEndpoints.vendorEarnings);
    return VendorResponse.fromJson(response.data['data']);
  }

  Future<List<PayoutResponse>> getPayoutHistory() async {
    final response = await _apiClient.get(ApiEndpoints.vendorPayouts);
    final list = response.data['data'] as List;
    return list.map((e) => PayoutResponse.fromJson(e)).toList();
  }

  Future<RevenueReportResponse> getRevenueReport() async {
    final response = await _apiClient.get(ApiEndpoints.vendorRevenueReport);
    return RevenueReportResponse.fromJson(response.data['data']);
  }

  Future<void> updateStoreProfile(Map<String, dynamic> data) async {
    await _apiClient.put(ApiEndpoints.vendorProfile, data: data);
  }

  Future<void> inviteStaff(String email) async {
    await _apiClient.post(ApiEndpoints.vendorInvite, params: {'email': email});
  }

  // Vendor Products
  Future<ProductResponse> createProduct(Map<String, dynamic> request) async {
    final response = await _apiClient.post(ApiEndpoints.vendorProducts, data: request);
    return ProductResponse.fromJson(response.data['data']);
  }

  Future<void> addImage(int productId, String imagePath, bool isPrimary) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(imagePath),
      'isPrimary': isPrimary,
    });
    await _apiClient.post('${ApiEndpoints.vendorProducts}/$productId/images', data: formData);
  }

  Future<void> removeImage(int imageId) async {
    await _apiClient.delete('${ApiEndpoints.vendorProducts}/images/$imageId');
  }

  Future<void> publishProduct(int productId) async {
    await _apiClient.post('${ApiEndpoints.vendorProducts}/$productId/publish');
  }

  Future<void> updateStock(int variantId, int quantity, String? reason) async {
    await _apiClient.put('${ApiEndpoints.vendorProducts}/variants/$variantId/stock', params: {
      'quantity': quantity,
      if (reason != null) 'reason': reason,
    });
  }

  Future<void> softDeleteProduct(int productId) async {
    await _apiClient.delete('${ApiEndpoints.vendorProducts}/$productId');
  }

  // Vendor Orders
  Future<List<OrderItemResponse>> getVendorOrderItems({String? status}) async {
    final response = await _apiClient.get(
      ApiEndpoints.vendorOrderItems,
      params: status != null ? {'status': status} : null,
    );
    final list = response.data['data'] as List;
    return list.map((e) => OrderItemResponse.fromJson(e)).toList();
  }

  Future<void> markItemAsShipped(int itemId, String trackingNumber, String courier) async {
    await _apiClient.put('${ApiEndpoints.vendorOrderItems}/$itemId/ship', params: {
      'trackingNumber': trackingNumber,
      'courier': courier,
    });
  }

  Future<void> markItemAsDelivered(int itemId) async {
    await _apiClient.put('${ApiEndpoints.vendorOrderItems}/$itemId/deliver');
  }
}
