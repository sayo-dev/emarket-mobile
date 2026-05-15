import 'package:emarket/features/order/data/models/order_models.dart';
import 'package:emarket/features/vendor/data/models/vendor_models.dart';
import 'package:equatable/equatable.dart';

abstract class AdminState extends Equatable {
  const AdminState();

  @override
  List<Object?> get props => [];
}

class AdminInitial extends AdminState {}

class AdminLoading extends AdminState {}

class AdminVendorsLoaded extends AdminState {
  final List<VendorResponse> vendors;

  const AdminVendorsLoaded(this.vendors);

  @override
  List<Object?> get props => [vendors];
}

class AdminOverdueOrdersLoaded extends AdminState {
  final List<OrderResponse> orders;

  const AdminOverdueOrdersLoaded(this.orders);

  @override
  List<Object?> get props => [orders];
}

class AdminCategoryOperationSuccess extends AdminState {
  final String message;

  const AdminCategoryOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class AdminVendorOperationSuccess extends AdminState {
  final String message;

  const AdminVendorOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class AdminError extends AdminState {
  final String message;

  const AdminError(this.message);

  @override
  List<Object?> get props => [message];
}
