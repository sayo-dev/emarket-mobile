import 'package:injectable/injectable.dart';
import '../../../core/network/api_client.dart';
import 'models/product_response.dart';
import '../../../core/resources/configs/api_endpoints.dart';

@lazySingleton
class ProductDataSource {
  final ApiClient _client;

  ProductDataSource(this._client);

  Future<List<ProductResponse>> getProducts({
    int page = 1,
    int size = 10,
    String? vendorId,
    String? name,
  }) async {
    final Map<String, dynamic> params = {'page': page, 'size': size};
    if (vendorId != null) {
      params['vendorId'] = vendorId;
    }
    if (name != null) {
      params['name'] = name;
    }

    final response = await _client.get(
      ApiEndpoints.products,
      params: params,
    );

    final data = response.data['data'];
    final content = data['content'] as List;
    return content
        .map((e) => ProductResponse.fromJson(e as Map<String, dynamic>))
        .toList();
  }
  Future<List<Map<String, dynamic>>> getCategories() async {
    final response = await _client.get(ApiEndpoints.categories);
    final data = response.data['data'] as List;
    return data.map((e) => e as Map<String, dynamic>).toList();
  }
}
