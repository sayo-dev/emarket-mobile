part of 'cart_bloc.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

class CartRequested extends CartEvent {}

class CartItemAdded extends CartEvent {
  final int variantId;
  final int quantity;

  const CartItemAdded(this.variantId, this.quantity);

  @override
  List<Object> get props => [variantId, quantity];
}

class CartItemUpdated extends CartEvent {
  final int itemId;
  final int quantity;

  const CartItemUpdated(this.itemId, this.quantity);

  @override
  List<Object> get props => [itemId, quantity];
}

class CartItemRemoved extends CartEvent {
  final int itemId;

  const CartItemRemoved(this.itemId);

  @override
  List<Object> get props => [itemId];
}

class CartCheckoutRequested extends CartEvent {}
