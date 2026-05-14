import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../data/models/vendor_models.dart';
import '../../data/repository.dart';

part 'vendor_order_event.dart';
part 'vendor_order_state.dart';

@injectable
class VendorOrderBloc extends Bloc<VendorOrderEvent, VendorOrderState> {
  final VendorRepository _repository;

  VendorOrderBloc(this._repository) : super(VendorOrderInitial()) {
    on<VendorOrdersRequested>(_onVendorOrdersRequested);
    on<VendorOrderMarkShipped>(_onVendorOrderMarkShipped);
    on<VendorOrderMarkDelivered>(_onVendorOrderMarkDelivered);
  }

  Future<void> _onVendorOrdersRequested(
    VendorOrdersRequested event,
    Emitter<VendorOrderState> emit,
  ) async {
    emit(VendorOrderLoading());
    final result = await _repository.getVendorOrderItems();
    result.fold(
      (error) => emit(VendorOrderError(error)),
      (orders) => emit(VendorOrderLoaded(orders)),
    );
  }

  Future<void> _onVendorOrderMarkShipped(
    VendorOrderMarkShipped event,
    Emitter<VendorOrderState> emit,
  ) async {
    final result = await _repository.markItemAsShipped(event.itemId, event.trackingNumber, event.courier);
    // On success or error, we fetch again to refresh state, but we also can emit side effects
    // In our case we just rely on UI catching errors via UI layer if we had a more complex state,
    // but here we just re-fetch orders. 
    result.fold(
      (error) => emit(VendorOrderError(error)),
      (_) => add(VendorOrdersRequested()),
    );
  }

  Future<void> _onVendorOrderMarkDelivered(
    VendorOrderMarkDelivered event,
    Emitter<VendorOrderState> emit,
  ) async {
    final result = await _repository.markItemAsDelivered(event.itemId);
    result.fold(
      (error) => emit(VendorOrderError(error)),
      (_) => add(VendorOrdersRequested()),
    );
  }
}
