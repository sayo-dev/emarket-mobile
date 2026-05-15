import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/login_request.dart';
import '../../data/models/login_response.dart';
import '../../data/models/register_account_request.dart';
import '../../data/models/vendor_request.dart';
import '../../data/repository.dart';
import '../../../../shared/services/app_globals.dart';
import '../../../../core/di/injection.dart';

part 'auth_event.dart';

part 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _repository;

  AuthBloc(this._repository) : super(AuthInitial()) {
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthRegisterCustomerRequested>(_onRegisterCustomerRequested);
    on<AuthRegisterVendorRequested>(_onRegisterVendorRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
    on<AuthVerifyOtpRequested>(_onVerifyOtpRequested);
    on<AuthResendOtpRequested>(_onResendOtpRequested);
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _repository.login(event.request);
    
    final state = await result.fold(
      (error) async => AuthError(error),
      (response) async {
        await sl<AppGlobals>().setToken(
          accessToken: response.accessToken,
          refreshToken: response.refreshToken,
        );
        await sl<AppGlobals>().setAccountType(response.accountType);
        return AuthAuthenticated(response);
      },
    );
    emit(state);
  }

  Future<void> _onRegisterCustomerRequested(
    AuthRegisterCustomerRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _repository.registerCustomer(event.request);
    result.fold(
      (error) => emit(AuthError(error)),
      (_) => emit(
        const AuthRegistrationSuccess('Registration successful! Please verify OTP.'),
      ),
    );
  }

  Future<void> _onRegisterVendorRequested(
    AuthRegisterVendorRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _repository.registerVendor(event.request);
    result.fold(
      (error) => emit(AuthError(error)),
      (_) => emit(
        const AuthRegistrationSuccess('Registration successful! Please verify OTP.'),
      ),
    );
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    emit(AuthUnauthenticated());
  }

  Future<void> _onVerifyOtpRequested(
    AuthVerifyOtpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _repository.verifyOtp(event.email, event.otp);
    result.fold(
      (error) => emit(AuthError(error)),
      (_) => emit(const AuthOtpVerificationSuccess('OTP verified successfully! Please login.')),
    );
  }

  Future<void> _onResendOtpRequested(
    AuthResendOtpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final result = await _repository.resendOtp(event.email);
    result.fold(
      (error) => emit(AuthError(error)),
      (_) => emit(const AuthOtpResendSuccess('OTP resent successfully!')),
    );
  }
}
