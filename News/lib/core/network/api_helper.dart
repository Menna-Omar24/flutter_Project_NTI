import 'package:dio/dio.dart';
import 'end_points.dart';
import 'api_response.dart';

class ApiHelper {
  // Singleton
  static final ApiHelper _instance = ApiHelper._init();
  factory ApiHelper() => _instance;
  ApiHelper._init();

  // Dio for News API
  final Dio newsDio = Dio(
    BaseOptions(
      baseUrl: EndPoints.baseUrl,
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
    ),
  );

  // Dio for Weather API
  final Dio weatherDio = Dio(
    BaseOptions(
      baseUrl: EndPoints.weatherBaseUrl,
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
    ),
  );

  /// ================= NEWS REQUESTS ================= ///
  Future<ApiResponse> getNews({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    return ApiResponse.fromResponse(
      await newsDio.get(
        endPoint,
        queryParameters: queryParameters,
      ),
    );
  }

  Future<ApiResponse> postNews({
    required String endPoint,
    Map<String, dynamic>? data,
    bool isFormData = true,
  }) async {
    return ApiResponse.fromResponse(
      await newsDio.post(
        endPoint,
        data: isFormData ? FormData.fromMap(data ?? {}) : data,
      ),
    );
  }

  /// ================= WEATHER REQUESTS ================= ///
  Future<ApiResponse> getWeather({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    return ApiResponse.fromResponse(
      await weatherDio.get(
        endPoint,
        queryParameters: queryParameters,
      ),
    );
  }

  Future<ApiResponse> postWeather({
    required String endPoint,
    Map<String, dynamic>? data,
    bool isFormData = true,
  }) async {
    return ApiResponse.fromResponse(
      await weatherDio.post(
        endPoint,
        data: isFormData ? FormData.fromMap(data ?? {}) : data,
      ),
    );
  }
}
