import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../data/repository.dart';
import 'admin_event.dart';
import 'admin_state.dart';

@injectable
class AdminBloc extends Bloc<AdminEvent, AdminState> {
  final AdminRepository _repository;

  AdminBloc(this._repository) : super(AdminInitial()) {
    on<AdminVendorsRequested>(_onVendorsRequested);
    on<AdminApproveVendorRequested>(_onApproveVendor);
    on<AdminSuspendVendorRequested>(_onSuspendVendor);
    on<AdminOverdueOrdersRequested>(_onOverdueOrders);
    on<AdminCreateCategoryRequested>(_onCreateCategory);
    on<AdminUpdateCategoryRequested>(_onUpdateCategory);
    on<AdminDeleteCategoryRequested>(_onDeleteCategory);
  }

  Future<void> _onVendorsRequested(
    AdminVendorsRequested event,
    Emitter<AdminState> emit,
  ) async {
    emit(AdminLoading());
    final result = await _repository.getAllVendors(
      businessName: event.businessName,
      status: event.status,
      page: event.page,
      size: event.size,
    );
    result.fold(
      (error) => emit(AdminError(error)),
      (vendors) => emit(AdminVendorsLoaded(vendors)),
    );
  }

  Future<void> _onApproveVendor(
    AdminApproveVendorRequested event,
    Emitter<AdminState> emit,
  ) async {
    emit(AdminLoading());
    final result = await _repository.approveVendor(event.vendorId);
    result.fold(
      (error) => emit(AdminError(error)),
      (_) => emit(const AdminVendorOperationSuccess('Vendor approved successfully')),
    );
  }

  Future<void> _onSuspendVendor(
    AdminSuspendVendorRequested event,
    Emitter<AdminState> emit,
  ) async {
    emit(AdminLoading());
    final result = await _repository.suspendVendor(event.vendorId);
    result.fold(
      (error) => emit(AdminError(error)),
      (_) => emit(const AdminVendorOperationSuccess('Vendor suspended successfully')),
    );
  }

  Future<void> _onOverdueOrders(
    AdminOverdueOrdersRequested event,
    Emitter<AdminState> emit,
  ) async {
    emit(AdminLoading());
    final result = await _repository.getOverdueOrders();
    result.fold(
      (error) => emit(AdminError(error)),
      (orders) => emit(AdminOverdueOrdersLoaded(orders)),
    );
  }

  Future<void> _onCreateCategory(
    AdminCreateCategoryRequested event,
    Emitter<AdminState> emit,
  ) async {
    emit(AdminLoading());
    final result = await _repository.createCategory(event.request);
    result.fold(
      (error) => emit(AdminError(error)),
      (_) => emit(const AdminCategoryOperationSuccess('Category created successfully')),
    );
  }

  Future<void> _onUpdateCategory(
    AdminUpdateCategoryRequested event,
    Emitter<AdminState> emit,
  ) async {
    emit(AdminLoading());
    final result = await _repository.updateCategory(event.id, event.request);
    result.fold(
      (error) => emit(AdminError(error)),
      (_) => emit(const AdminCategoryOperationSuccess('Category updated successfully')),
    );
  }

  Future<void> _onDeleteCategory(
    AdminDeleteCategoryRequested event,
    Emitter<AdminState> emit,
  ) async {
    emit(AdminLoading());
    final result = await _repository.deleteCategory(event.id);
    result.fold(
      (error) => emit(AdminError(error)),
      (_) => emit(const AdminCategoryOperationSuccess('Category deleted successfully')),
    );
  }
}
