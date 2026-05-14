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
