import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../data/repository.dart';
import 'vendor_settings_event.dart';
import 'vendor_settings_state.dart';

@injectable
class VendorSettingsBloc extends Bloc<VendorSettingsEvent, VendorSettingsState> {
  final VendorRepository _repository;

  VendorSettingsBloc(this._repository) : super(VendorSettingsInitial()) {
    on<VendorProfileUpdateRequested>(_onProfileUpdate);
    on<VendorEarningsRequested>(_onEarningsRequested);
    on<VendorPayoutsRequested>(_onPayoutsRequested);
    on<VendorInviteRequested>(_onInviteRequested);
    on<VendorRevenueReportRequested>(_onRevenueReportRequested);
  }

  Future<void> _onProfileUpdate(
    VendorProfileUpdateRequested event,
    Emitter<VendorSettingsState> emit,
  ) async {
    emit(VendorSettingsLoading());
    final result = await _repository.updateStoreProfile(event.request.toJson());
    result.fold(
      (error) => emit(VendorSettingsError(error)),
      (_) => emit(VendorProfileUpdateSuccess()),
    );
  }

  Future<void> _onEarningsRequested(
    VendorEarningsRequested event,
    Emitter<VendorSettingsState> emit,
  ) async {
    emit(VendorSettingsLoading());
    final result = await _repository.getEarningsSummary();
    result.fold(
      (error) => emit(VendorSettingsError(error)),
      (earnings) => emit(VendorEarningsLoaded(earnings)),
    );
  }

  Future<void> _onPayoutsRequested(
    VendorPayoutsRequested event,
    Emitter<VendorSettingsState> emit,
  ) async {
    emit(VendorPayoutsLoading());
    final result = await _repository.getPayoutHistory();
    result.fold(
      (error) => emit(VendorSettingsError(error)),
      (payouts) => emit(VendorPayoutsLoaded(payouts)),
    );
  }

  Future<void> _onInviteRequested(
    VendorInviteRequested event,
    Emitter<VendorSettingsState> emit,
  ) async {
    emit(VendorSettingsLoading());
    final result = await _repository.inviteStaff(event.email);
    result.fold(
      (error) => emit(VendorSettingsError(error)),
      (_) => emit(VendorInviteSuccess()),
    );
  }

  Future<void> _onRevenueReportRequested(
    VendorRevenueReportRequested event,
    Emitter<VendorSettingsState> emit,
  ) async {
    emit(VendorRevenueReportLoading());
    final result = await _repository.getRevenueReport();
    result.fold(
      (error) => emit(VendorSettingsError(error)),
      (report) => emit(VendorRevenueReportLoaded(report)),
    );
  }
}
