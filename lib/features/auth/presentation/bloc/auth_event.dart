part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthLoginRequested extends AuthEvent {
  final LoginRequest request;

  const AuthLoginRequested(this.request);

  @override
  List<Object?> get props => [request];
}

class AuthRegisterCustomerRequested extends AuthEvent {
  final RegisterAccountRequest request;

  const AuthRegisterCustomerRequested(this.request);

  @override
  List<Object?> get props => [request];
}

class AuthRegisterVendorRequested extends AuthEvent {
  final VendorRequest request;

  const AuthRegisterVendorRequested(this.request);

  @override
  List<Object?> get props => [request];
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

class AuthVerifyOtpRequested extends AuthEvent {
  final String email;
  final String otp;

  const AuthVerifyOtpRequested(this.email, this.otp);

  @override
  List<Object?> get props => [email, otp];
}

class AuthResendOtpRequested extends AuthEvent {
  final String email;

  const AuthResendOtpRequested(this.email);

  @override
  List<Object?> get props => [email];
}
