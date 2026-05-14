import 'package:equatable/equatable.dart';
import '../../data/models/vendor_models.dart';

abstract class VendorSettingsEvent extends Equatable {
  const VendorSettingsEvent();

  @override
  List<Object?> get props => [];
}

class VendorProfileUpdateRequested extends VendorSettingsEvent {
  final UpdateVendorProfileRequest request;

  const VendorProfileUpdateRequested(this.request);

  @override
  List<Object?> get props => [request];
}

class VendorEarningsRequested extends VendorSettingsEvent {}

class VendorPayoutsRequested extends VendorSettingsEvent {}

class VendorInviteRequested extends VendorSettingsEvent {
  final String email;

  const VendorInviteRequested(this.email);

  @override
  List<Object?> get props => [email];
}

class VendorRevenueReportRequested extends VendorSettingsEvent {}
