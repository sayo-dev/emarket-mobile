import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/network/exceptions/api_exceptions.dart';
import 'datasource.dart';
import 'models/order_models.dart';

@lazySingleton
class OrderRepository {
  final OrderDataSource _dataSource;

  OrderRepository(this._dataSource);

  Future<Either<String, List<OrderResponse>>> getCustomerOrders() async {
    try {
      final response = await _dataSource.getCustomerOrders();
      return Right(response);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> requestCancellation(int orderId) async {
    try {
      await _dataSource.requestCancellation(orderId);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> markOrderAsPaid(int orderId) async {
    try {
      await _dataSource.markOrderAsPaid(orderId);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> createReview(int orderItemId, Map<String, dynamic> request) async {
    try {
      await _dataSource.createReview(orderItemId, request);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }
}
