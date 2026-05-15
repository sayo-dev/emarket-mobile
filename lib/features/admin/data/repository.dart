import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'datasource.dart';
import 'models/admin_models.dart';
import '../../vendor/data/models/vendor_models.dart';
import '../../order/data/models/order_models.dart';

@lazySingleton
class AdminRepository {
  final AdminDataSource _dataSource;

  AdminRepository(this._dataSource);

  Future<Either<String, void>> approveVendor(String vendorId) async {
    try {
      await _dataSource.approveVendor(vendorId);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> suspendVendor(String vendorId) async {
    try {
      await _dataSource.suspendVendor(vendorId);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<VendorResponse>>> getAllVendors({
    String? businessName,
    String? status,
    int page = 1,
    int size = 10,
  }) async {
    try {
      final vendors = await _dataSource.getAllVendors(
        businessName: businessName,
        status: status,
        page: page,
        size: size,
      );
      return Right(vendors);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, List<OrderResponse>>> getOverdueOrders() async {
    try {
      final orders = await _dataSource.getOverdueOrders();
      return Right(orders);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> createCategory(CreateCategoryRequest request) async {
    try {
      await _dataSource.createCategory(request);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, AdminCategoryResponse>> updateCategory(int id, CreateCategoryRequest request) async {
    try {
      final category = await _dataSource.updateCategory(id, request);
      return Right(category);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, void>> deleteCategory(int id) async {
    try {
      await _dataSource.deleteCategory(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
