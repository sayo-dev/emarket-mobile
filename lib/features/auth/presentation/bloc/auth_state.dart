part of 'auth_bloc.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthAuthenticated extends AuthState {
  final LoginResponse response;
  const AuthAuthenticated(this.response);

  @override
  List<Object?> get props => [response];
}

final class AuthUnauthenticated extends AuthState {}

final class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}

final class AuthRegistrationSuccess extends AuthState {
  final String message;
  const AuthRegistrationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

final class AuthOtpVerificationSuccess extends AuthState {
  final String message;
  const AuthOtpVerificationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

final class AuthOtpResendSuccess extends AuthState {
  final String message;
  const AuthOtpResendSuccess(this.message);

  @override
  List<Object?> get props => [message];
}
