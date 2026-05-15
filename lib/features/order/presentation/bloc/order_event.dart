part of 'order_bloc.dart';

abstract class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object> get props => [];
}

class OrdersRequested extends OrderEvent {}

class OrderCancellationRequested extends OrderEvent {
  final int orderId;

  const OrderCancellationRequested(this.orderId);

  @override
  List<Object> get props => [orderId];
}

class OrderPayRequested extends OrderEvent {
  final int orderId;

  const OrderPayRequested(this.orderId);

  @override
  List<Object> get props => [orderId];
}

class CreateReviewRequested extends OrderEvent {
  final int orderItemId;
  final Map<String, dynamic> request;

  const CreateReviewRequested(this.orderItemId, this.request);

  @override
  List<Object> get props => [orderItemId, request];
}
