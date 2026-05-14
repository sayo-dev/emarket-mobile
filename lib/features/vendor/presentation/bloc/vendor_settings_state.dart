import 'package:equatable/equatable.dart';
import '../../data/models/vendor_models.dart';

abstract class VendorSettingsState extends Equatable {
  const VendorSettingsState();

  @override
  List<Object?> get props => [];
}

class VendorSettingsInitial extends VendorSettingsState {}

class VendorSettingsLoading extends VendorSettingsState {}

class VendorRevenueReportLoading extends VendorSettingsState {}

class VendorPayoutsLoading extends VendorSettingsState {}

class VendorProfileUpdateSuccess extends VendorSettingsState {}

class VendorInviteSuccess extends VendorSettingsState {}

class VendorEarningsLoaded extends VendorSettingsState {
  final VendorResponse earnings;

  const VendorEarningsLoaded(this.earnings);

  @override
  List<Object?> get props => [earnings];
}

class VendorPayoutsLoaded extends VendorSettingsState {
  final List<PayoutResponse> payouts;

  const VendorPayoutsLoaded(this.payouts);

  @override
  List<Object?> get props => [payouts];
}

class VendorRevenueReportLoaded extends VendorSettingsState {
  final RevenueReportResponse report;

  const VendorRevenueReportLoaded(this.report);

  @override
  List<Object?> get props => [report];
}

class VendorSettingsError extends VendorSettingsState {
  final String message;

  const VendorSettingsError(this.message);

  @override
  List<Object?> get props => [message];
}
