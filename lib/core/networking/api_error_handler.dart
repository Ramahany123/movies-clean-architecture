import 'package:clean_architecture/core/networking/error/failures.dart';
import 'package:dio/dio.dart';

class ApiErrorHandler {
  static Failure handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return const ServerFailure('Connection timed out. Please try again.');
        case DioExceptionType.badResponse:
          return _handleStatusCode(error.response);
        case DioExceptionType.cancel:
          return const ServerFailure('Request was cancelled by the client.');
        case DioExceptionType.connectionError:
          return const NetworkFailure('No internet connection detected.');
        case DioExceptionType.badCertificate:
        case DioExceptionType.unknown:
          return const ServerFailure('An unexpected network error occurred.');
      }
    }
    return ServerFailure('An unknown error occurred: $error');
  }

  static Failure _handleStatusCode(Response? response) {
    if (response == null) {
      return const ServerFailure('Unknown server error occurred.');
    }

    final int statusCode = response.statusCode ?? 0;

    final data = response.data;

    final message = data is Map ? data['status_message'] : null;

    final apiMessage = message is String && message.trim().isNotEmpty
        ? message
        : 'Server error. Please try again.';
    switch (statusCode) {
      case 400:
      case 401:
      case 403:
      case 404:
        return ServerFailure(apiMessage);
      case 500:
      case 502:
      case 503:
        return const ServerFailure('Internal server error.');
      default:
        return const ServerFailure('Something went wrong. Please try again.');
    }
  }
}
