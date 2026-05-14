import 'package:dartz/dartz.dart';
import '../../../../core/network/exceptions/api_exceptions.dart';
import '../../product/data/models/product_response.dart';
import 'datasource.dart';
import 'models/vendor_models.dart';

import 'package:injectable/injectable.dart';

@lazySingleton
class VendorRepository {
  final VendorDataSource _dataSource;

  VendorRepository(this._dataSource);

  Future<Either<String, VendorResponse>> getEarningsSummary() async {
    try {
      final response = await _dataSource.getEarningsSummary();
      return Right(response);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, List<PayoutResponse>>> getPayoutHistory() async {
    try {
      final response = await _dataSource.getPayoutHistory();
      return Right(response);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, RevenueReportResponse>> getRevenueReport() async {
    try {
      final response = await _dataSource.getRevenueReport();
      return Right(response);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> updateStoreProfile(Map<String, dynamic> data) async {
    try {
      await _dataSource.updateStoreProfile(data);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> inviteStaff(String email) async {
    try {
      await _dataSource.inviteStaff(email);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  // Vendor Products
  Future<Either<String, ProductResponse>> createProduct(Map<String, dynamic> request) async {
    try {
      final response = await _dataSource.createProduct(request);
      return Right(response);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> addImage(int productId, String imagePath, bool isPrimary) async {
    try {
      await _dataSource.addImage(productId, imagePath, isPrimary);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> removeImage(int imageId) async {
    try {
      await _dataSource.removeImage(imageId);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> publishProduct(int productId) async {
    try {
      await _dataSource.publishProduct(productId);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> updateStock(int variantId, int quantity, String? reason) async {
    try {
      await _dataSource.updateStock(variantId, quantity, reason);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> softDeleteProduct(int productId) async {
    try {
      await _dataSource.softDeleteProduct(productId);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  // Vendor Orders
  Future<Either<String, List<OrderItemResponse>>> getVendorOrderItems({String? status}) async {
    try {
      final response = await _dataSource.getVendorOrderItems(status: status);
      return Right(response);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> markItemAsShipped(int itemId, String trackingNumber, String courier) async {
    try {
      await _dataSource.markItemAsShipped(itemId, trackingNumber, courier);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> markItemAsDelivered(int itemId) async {
    try {
      await _dataSource.markItemAsDelivered(itemId);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }
}
