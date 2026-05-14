import 'dart:io';
import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../utils/logger.dart';

part 'api_exceptions.freezed.dart';

@freezed
sealed class ApiExceptions with _$ApiExceptions {
  const factory ApiExceptions.requestCancelled() = RequestCancelled;

  const factory ApiExceptions.unauthorisedRequest() = UnauthorisedRequest;

  const factory ApiExceptions.badRequest() = BadRequest;

  const factory ApiExceptions.notFound(String reason) = NotFound;

  const factory ApiExceptions.methodNotAllowed() = MethodNotAllowed;

  const factory ApiExceptions.notAcceptable() = NotAcceptable;

  const factory ApiExceptions.requestTimeout() = RequestTimeout;

  const factory ApiExceptions.sendTimeout() = SendTimeout;

  const factory ApiExceptions.conflict() = Conflict;

  const factory ApiExceptions.internalServerError() = InternalServerError;

  const factory ApiExceptions.notImplemented() = NotImplemented;

  const factory ApiExceptions.serviceUnavailable() = ServiceUnavailable;

  const factory ApiExceptions.noInternetConnection() = NoInternetConnection;

  const factory ApiExceptions.formatException() = FormatException;

  const factory ApiExceptions.unableToProcess() = UnableToProcess;

  const factory ApiExceptions.defaultError(String error) = DefaultError;

  const factory ApiExceptions.unexpectedError() = UnexpectedError;

  static ApiExceptions getDioException(error) {
    ApiExceptions apiExceptions;
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.cancel:
          apiExceptions = const ApiExceptions.requestCancelled();
          break;
        case DioExceptionType.connectionTimeout:
          apiExceptions = const ApiExceptions.requestTimeout();
          break;
        case DioExceptionType.unknown:
          apiExceptions = const ApiExceptions.noInternetConnection();
          break;
        case DioExceptionType.receiveTimeout:
          apiExceptions = const ApiExceptions.sendTimeout();
          break;
        case DioExceptionType.badResponse:
          final response = error.response;
          if (response != null && response.data != null) {
            final data = response.data;
            String? message;

            if (data is Map) {
              if (data['errors'] is List &&
                  (data['errors'] as List).isNotEmpty) {
                final firstError = (data['errors'] as List).first;
                if (firstError is Map) {
                  message = firstError['message']?.toString();
                }
              }

              if (message == null) {
                final msg = data['message'] ?? data['error'] ?? data['detail'] ?? data['title'];
                if (msg is List && msg.isNotEmpty) {
                  message = msg.first?.toString();
                } else {
                  message = msg?.toString();
                }
              }
            } else {
              message = data.toString();
            }

            apiExceptions = ApiExceptions.notFound(message ?? "Server error");
          } else {
            apiExceptions = const ApiExceptions.unexpectedError();
          }
          break;
        case DioExceptionType.sendTimeout:
          apiExceptions = const ApiExceptions.sendTimeout();
          break;
        case DioExceptionType.badCertificate:
          apiExceptions = const ApiExceptions.notAcceptable();
          break;
        case DioExceptionType.connectionError:
          apiExceptions = const ApiExceptions.noInternetConnection();
          break;
      }
    } else if (error is SocketException) {
      apiExceptions = const ApiExceptions.noInternetConnection();
    } else {
      Console.log(
        'ApiExceptions',
        'Unexpected error type: ${error.runtimeType}',
        error: error,
      );
      apiExceptions = const ApiExceptions.unexpectedError();
    }
    return apiExceptions;
  }

  static String getErrorMessage(dynamic error) {
    var errorMessage = "";
    final ApiExceptions apiExceptions;

    if (error is ApiExceptions) {
      apiExceptions = error;
    } else {
      apiExceptions = getDioException(error);
    }

    apiExceptions.when(
      notImplemented: () {
        errorMessage = "Not Implemented";
      },
      requestCancelled: () {
        errorMessage = "Request Cancelled";
      },
      internalServerError: () {
        errorMessage = "Internal Server Error";
      },
      notFound: (String reason) {
        errorMessage = reason;
      },
      serviceUnavailable: () {
        errorMessage = "Service Unavailable";
      },
      methodNotAllowed: () {
        errorMessage = "Method Not Allowed";
      },
      badRequest: () {
        errorMessage = "Bad request";
      },
      unauthorisedRequest: () {
        errorMessage = "Unauthorised request";
      },
      unexpectedError: () {
        errorMessage = "An unexpected error occurred. Please try again.";
      },
      requestTimeout: () {
        errorMessage = "Connection request timeout";
      },
      noInternetConnection: () {
        errorMessage = "No internet connection. Please try again.";
      },
      conflict: () {
        errorMessage = "Error due to a conflict";
      },
      sendTimeout: () {
        errorMessage = "Send timeout in connection with server";
      },
      unableToProcess: () {
        errorMessage = "Unable to process the data. Please check your input.";
      },
      defaultError: (String error) {
        errorMessage = error;
      },
      formatException: () {
        errorMessage = "Data format is not correct.";
      },
      notAcceptable: () {
        errorMessage = "Not acceptable";
      },
    );
    return errorMessage;
  }
}
