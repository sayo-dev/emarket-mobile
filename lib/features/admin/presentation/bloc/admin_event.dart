import 'package:equatable/equatable.dart';
import '../../data/models/admin_models.dart';

abstract class AdminEvent extends Equatable {
  const AdminEvent();

  @override
  List<Object?> get props => [];
}

class AdminVendorsRequested extends AdminEvent {
  final String? businessName;
  final String? status;
  final int page;
  final int size;

  const AdminVendorsRequested({
    this.businessName,
    this.status,
    this.page = 1,
    this.size = 10,
  });

  @override
  List<Object?> get props => [businessName, status, page, size];
}

class AdminApproveVendorRequested extends AdminEvent {
  final String vendorId;

  const AdminApproveVendorRequested(this.vendorId);

  @override
  List<Object?> get props => [vendorId];
}

class AdminSuspendVendorRequested extends AdminEvent {
  final String vendorId;

  const AdminSuspendVendorRequested(this.vendorId);

  @override
  List<Object?> get props => [vendorId];
}

class AdminOverdueOrdersRequested extends AdminEvent {}

class AdminCreateCategoryRequested extends AdminEvent {
  final CreateCategoryRequest request;

  const AdminCreateCategoryRequested(this.request);

  @override
  List<Object?> get props => [request];
}

class AdminUpdateCategoryRequested extends AdminEvent {
  final int id;
  final CreateCategoryRequest request;

  const AdminUpdateCategoryRequested(this.id, this.request);

  @override
  List<Object?> get props => [id, request];
}

class AdminDeleteCategoryRequested extends AdminEvent {
  final int id;

  const AdminDeleteCategoryRequested(this.id);

  @override
  List<Object?> get props => [id];
}
