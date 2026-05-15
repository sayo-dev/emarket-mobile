import 'package:injectable/injectable.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/resources/configs/api_endpoints.dart';
import 'models/admin_models.dart';
import '../../vendor/data/models/vendor_models.dart';
import '../../order/data/models/order_models.dart';

@lazySingleton
class AdminDataSource {
  final ApiClient _client;

  AdminDataSource(this._client);

  Future<void> approveVendor(String vendorId) async {
    await _client.patch('${ApiEndpoints.adminApproveVendor}/$vendorId');
  }

  Future<void> suspendVendor(String vendorId) async {
    await _client.patch('${ApiEndpoints.adminSuspendVendor}/$vendorId');
  }

  Future<List<VendorResponse>> getAllVendors({
    String? businessName,
    String? status,
    int page = 1,
    int size = 10,
  }) async {
    final params = {
      if (businessName != null) 'businessName': businessName,
      if (status != null) 'status': status,
      'page': page,
      'size': size,
    };
    final response = await _client.get(ApiEndpoints.adminAllVendors, params: params);
    final data = response.data['data']['content'] as List;
    return data.map((e) => VendorResponse.fromJson(e)).toList();
  }

  Future<List<OrderResponse>> getOverdueOrders() async {
    final response = await _client.get(ApiEndpoints.adminOverdueOrders);
    final data = response.data['data'] as List;
    return data.map((e) => OrderResponse.fromJson(e)).toList();
  }

  Future<void> createCategory(CreateCategoryRequest request) async {
    await _client.post(ApiEndpoints.adminCategories, data: request.toJson());
  }

  Future<AdminCategoryResponse> updateCategory(int id, CreateCategoryRequest request) async {
    final response = await _client.put('${ApiEndpoints.adminCategories}/$id', data: request.toJson());
    return AdminCategoryResponse.fromJson(response.data['data']);
  }

  Future<void> deleteCategory(int id) async {
    await _client.delete('${ApiEndpoints.adminCategories}/$id');
  }
}
