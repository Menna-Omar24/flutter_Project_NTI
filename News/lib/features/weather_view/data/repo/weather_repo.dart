

import 'package:dartz/dartz.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/end_points.dart';
import '../models/weather_response_model.dart';

class WeatherRepo {
  ApiHelper apiHelper = ApiHelper();

  Future<Either<String, WeatherResponseModel>> getCurrentWeather(String city) async {
    try {
      var response = await apiHelper.getWeather(
        endPoint: EndPoints.weather,
        queryParameters: {
          'q': city,
          'appid': '39ef56aa87e0f9d833e66cd9111de959',
          'units': 'metric',
        },
      );

      if (response.status) {
        try {
          WeatherResponseModel model = WeatherResponseModel.fromJson(
            response.data as Map<String, dynamic>,
          );
          return Right(model);
        } catch (e) {
          return Left("Failed to parse weather data: $e");
        }
      }
      else {
        String errorMessage = response.message.isNotEmpty
            ? response.message
            : "Failed to fetch weather data (Code: ${response.statusCode})";
        return Left(errorMessage);
      }
    } catch (e) {
      return Left(ApiResponse.fromError(e).message);
    }
  }
}


