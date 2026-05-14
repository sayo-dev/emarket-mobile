import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../data/models/cart_models.dart';
import '../../data/repository.dart';

part 'cart_event.dart';
part 'cart_state.dart';

@injectable
class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository _repository;

  CartBloc(this._repository) : super(CartInitial()) {
    on<CartRequested>(_onCartRequested);
    on<CartItemAdded>(_onCartItemAdded);
    on<CartItemUpdated>(_onCartItemUpdated);
    on<CartItemRemoved>(_onCartItemRemoved);
    on<CartCheckoutRequested>(_onCartCheckoutRequested);
  }

  Future<void> _onCartRequested(
    CartRequested event,
    Emitter<CartState> emit,
  ) async {
    emit(CartLoading());
    final result = await _repository.getCart();
    result.fold(
      (error) => emit(CartError(error)),
      (cart) => emit(CartLoaded(cart)),
    );
  }

  Future<void> _onCartItemAdded(
    CartItemAdded event,
    Emitter<CartState> emit,
  ) async {
    final result = await _repository.addToCart(event.variantId, event.quantity);
    result.fold(
      (error) => emit(CartError(error)),
      (_) => add(CartRequested()),
    );
  }

  Future<void> _onCartItemUpdated(
    CartItemUpdated event,
    Emitter<CartState> emit,
  ) async {
    final result = await _repository.updateCartItemQuantity(event.itemId, event.quantity);
    result.fold(
      (error) => emit(CartError(error)),
      (_) => add(CartRequested()),
    );
  }

  Future<void> _onCartItemRemoved(
    CartItemRemoved event,
    Emitter<CartState> emit,
  ) async {
    final result = await _repository.removeCartItem(event.itemId);
    result.fold(
      (error) => emit(CartError(error)),
      (_) => add(CartRequested()),
    );
  }

  Future<void> _onCartCheckoutRequested(
    CartCheckoutRequested event,
    Emitter<CartState> emit,
  ) async {
    final result = await _repository.checkout();
    result.fold(
      (error) => emit(CartError(error)),
      (_) => add(CartRequested()),
    );
  }
}
