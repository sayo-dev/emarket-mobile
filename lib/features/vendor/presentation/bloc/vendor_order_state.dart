part of 'vendor_order_bloc.dart';

abstract class VendorOrderState extends Equatable {
  const VendorOrderState();

  @override
  List<Object> get props => [];
}

class VendorOrderInitial extends VendorOrderState {}

class VendorOrderLoading extends VendorOrderState {}

class VendorOrderLoaded extends VendorOrderState {
  final List<OrderItemResponse> orders;

  const VendorOrderLoaded(this.orders);

  @override
  List<Object> get props => [orders];
}

class VendorOrderError extends VendorOrderState {
  final String message;

  const VendorOrderError(this.message);

  @override
  List<Object> get props => [message];
}
