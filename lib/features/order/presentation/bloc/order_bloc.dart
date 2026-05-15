import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../data/models/order_models.dart';
import '../../data/repository.dart';

part 'order_event.dart';
part 'order_state.dart';

@injectable
class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final OrderRepository _repository;

  OrderBloc(this._repository) : super(OrderInitial()) {
    on<OrdersRequested>(_onOrdersRequested);
    on<OrderCancellationRequested>(_onOrderCancellationRequested);
    on<OrderPayRequested>(_onOrderPayRequested);
    on<CreateReviewRequested>(_onCreateReviewRequested);
  }

  Future<void> _onOrdersRequested(
    OrdersRequested event,
    Emitter<OrderState> emit,
  ) async {
    emit(OrderLoading());
    final result = await _repository.getCustomerOrders();
    result.fold(
      (error) => emit(OrderError(error)),
      (orders) => emit(OrderLoaded(orders)),
    );
  }

  Future<void> _onOrderCancellationRequested(
    OrderCancellationRequested event,
    Emitter<OrderState> emit,
  ) async {
    final result = await _repository.requestCancellation(event.orderId);
    result.fold(
      (error) => emit(OrderError(error)),
      (_) => add(OrdersRequested()),
    );
  }

  Future<void> _onOrderPayRequested(
    OrderPayRequested event,
    Emitter<OrderState> emit,
  ) async {
    final result = await _repository.markOrderAsPaid(event.orderId);
    result.fold(
      (error) => emit(OrderError(error)),
      (_) => add(OrdersRequested()),
    );
  }

  Future<void> _onCreateReviewRequested(
    CreateReviewRequested event,
    Emitter<OrderState> emit,
  ) async {
    final result = await _repository.createReview(event.orderItemId, event.request);
    result.fold(
      (error) => emit(OrderError(error)),
      (_) {
        emit(const OrderReviewSuccess());
        add(OrdersRequested());
      },
    );
  }
}
