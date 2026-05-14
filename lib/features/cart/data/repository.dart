import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/network/exceptions/api_exceptions.dart';
import 'datasource.dart';
import 'models/cart_models.dart';

@lazySingleton
class CartRepository {
  final CartDataSource _dataSource;

  CartRepository(this._dataSource);

  Future<Either<String, CartResponse>> getCart() async {
    try {
      final response = await _dataSource.getCart();
      return Right(response);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> addToCart(int variantId, int quantity) async {
    try {
      await _dataSource.addToCart(variantId, quantity);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> updateCartItemQuantity(int itemId, int quantity) async {
    try {
      await _dataSource.updateCartItemQuantity(itemId, quantity);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> removeCartItem(int itemId) async {
    try {
      await _dataSource.removeCartItem(itemId);
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }

  Future<Either<String, void>> checkout() async {
    try {
      await _dataSource.checkout();
      return const Right(null);
    } catch (e) {
      return Left(ApiExceptions.getErrorMessage(e));
    }
  }
}
