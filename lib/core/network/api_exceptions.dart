import 'package:dio/dio.dart';
import 'package:upply_app/core/network/api_erroe.dart';

class ApiExceptions {
  static ApiError handleError(DioException error) {
  if (error.response != null) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;

    if (data is Map<String, dynamic>) {
      return ApiError(
        message: data['message'] ?? 'Something went wrong',
        statuscode: statusCode,
      );
    }

    if (data is String) {
      return ApiError(
        message: data,
        statuscode: statusCode,
      );
    }
  }

  return ApiError(
    message: "Check your internet connection",
    statuscode: null,
  );
}
}
