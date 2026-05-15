import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../core/network/exceptions/api_exceptions.dart';
import 'datasource.dart';
import 'models/product_response.dart';

@lazySingleton
class ProductRepository {
  final ProductDataSource _dataSource;

  ProductRepository(this._dataSource);

  Future<Either<String, List<ProductResponse>>> getProducts({int page = 1, int size = 10, String? vendorId, String? name}) async {
    try {
      final response = await _dataSource.getProducts(page: page, size: size, vendorId: vendorId, name: name);
      return Right(response);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }
  Future<Either<String, List<Map<String, dynamic>>>> getCategories() async {
    try {
      final response = await _dataSource.getCategories();
      return Right(response);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }
}
