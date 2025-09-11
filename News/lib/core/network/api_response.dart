import 'package:dio/dio.dart';

class ApiResponse {
  final bool status;
  final int statusCode;
  final dynamic data;
  final String message;

  ApiResponse({
    required this.status,
    required this.statusCode,
    this.data,
    required this.message,
  });

  /// Factory method to handle Dio responses
  factory ApiResponse.fromResponse(Response response) {
    bool status = false;
    String message = '';

    if (response.data is Map<String, dynamic>) {
      final map = response.data as Map<String, dynamic>;

      if (map.containsKey("status")) {
        status = map["status"] == "ok";
        message = map["message"] ?? '';
      }
      else if (response.statusCode == 200) {
        status = true;
        message = "success";
      }
    } else {
      status = response.statusCode == 200;
      message = "success";
    }

    return ApiResponse(
      status: status,
      statusCode: response.statusCode ?? 500,
      data: response.data,
      message: message,
    );
  }

  /// Factory method to handle Dio or other exceptions
  factory ApiResponse.fromError(dynamic error) {
    print(error.toString());
    if (error is DioException) {
      return ApiResponse(
        status: false,
        data: error.response?.data,
        statusCode: error.response?.statusCode ?? 500,
        message: _handleDioError(error),
      );
    } else {
      return ApiResponse(
        status: false,
        statusCode: 500,
        message: 'An error occurred.',
      );
    }
  }

  static String _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return "Connection timeout, please try again.";
      case DioExceptionType.sendTimeout:
        return "Send timeout, please check your internet.";
      case DioExceptionType.receiveTimeout:
        return "Receive timeout, please try again later.";
      case DioExceptionType.badResponse:
        return _handleServerError(error.response);
      case DioExceptionType.cancel:
        return "Request was cancelled.";
      case DioExceptionType.connectionError:
        return "No internet connection.";
      default:
        return "Unknown error occurred.";
    }
  }

  /// Handling errors from the server response
  static String _handleServerError(Response? response) {
    if (response == null) return "No response from server.";
    if (response.data is Map<String, dynamic>) {
      if (response.data["message"] != null) {
        print("----- Handle Server Error ${response.data["message"]}");
        return response.data["message"];
      }
      return "An error occurred.";
    }
    return "Server error: ${response.statusMessage}";
  }
}
