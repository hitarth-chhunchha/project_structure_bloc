import 'package:dio/dio.dart';
import '../core/extension/context_extension.dart';
import '../core/navigation_key/global_key.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final String? errorCode;

  const ApiException({required this.message, this.statusCode, this.errorCode});

  static ApiException fromDioException(DioException error) {
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout) {
      return TimeoutException();
    }

    if (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.unknown) {
      if (error.error?.toString().contains('SocketException') == true ||
          error.error?.toString().contains('Network is unreachable') == true ||
          error.message?.contains('Failed host lookup') == true) {
        return NoInternetException();
      }
    }

    if (error.response != null) {
      final statusCode = error.response!.statusCode;
      final responseData = error.response!.data;
      String? message;

      if (responseData is Map<String, dynamic>) {
        message =
            responseData['message'] as String? ??
            responseData['error'] as String?;
      }

      switch (statusCode) {
        case 400:
          return BadRequestException(message);
        case 401:
          return UnauthorizedException(message);
        case 404:
          return NotFoundException(message);
        case 500:
          return InternalServerErrorException(message);
        case 503:
          return UnderMaintenanceException(message);
        default:
          return ApiException(
            message: message ?? GlobalVariable.appContext.tr.error,
            statusCode: statusCode,
            errorCode: 'HTTP_$statusCode',
          );
      }
    }

    return ApiException(
      message: error.message ?? GlobalVariable.appContext.tr.error,
      errorCode: 'UNKNOWN_ERROR',
    );
  }

  @override
  String toString() => message;
}

class NoInternetException extends ApiException {
  NoInternetException() : super(message: GlobalVariable.appContext.tr.noInternetAvailable, errorCode: 'NO_INTERNET');
}

class NotFoundException extends ApiException {
  NotFoundException([String? message])
    : super(message: message ?? GlobalVariable.appContext.tr.error, statusCode: 404, errorCode: 'NOT_FOUND');
}

class InternalServerErrorException extends ApiException {
  InternalServerErrorException([String? message])
    : super(
        message: message ?? GlobalVariable.appContext.tr.error,
        statusCode: 500,
        errorCode: 'INTERNAL_SERVER_ERROR',
      );
}

class UnderMaintenanceException extends ApiException {
  UnderMaintenanceException([String? message])
    : super(message: message ?? GlobalVariable.appContext.tr.error, statusCode: 503, errorCode: 'UNDER_MAINTENANCE');
}

class UnauthorizedException extends ApiException {
  UnauthorizedException([String? message])
    : super(message: message ?? GlobalVariable.appContext.tr.error, statusCode: 401, errorCode: 'UNAUTHORIZED');
}

class BadRequestException extends ApiException {
  BadRequestException([String? message])
    : super(message: message ?? GlobalVariable.appContext.tr.error, statusCode: 400, errorCode: 'BAD_REQUEST');
}

class TimeoutException extends ApiException {
  TimeoutException() : super(message: GlobalVariable.appContext.tr.error, errorCode: 'TIMEOUT');
}
