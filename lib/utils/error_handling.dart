import 'package:dio/dio.dart';

class ErrorHandling {
  static String getErrorMessage(
      DioException? dioException, String? errorMessage, int statusCode) {
    if (errorMessage != null) {
      return errorMessage;
    } else if (dioException != null && dioException.response != null) {
      final data = dioException.response?.data;
      return (data is Map ? data["data"]?.toString() : null) ??
          dioException.message ??
          "Something went wrong";
    }
    return "Something went wrong";
  }
}