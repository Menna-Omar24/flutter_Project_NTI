import '../data/models/weather_response_model.dart';

abstract class WeatherState {}

class WeatherInitial extends WeatherState {}

class WeatherLoading extends WeatherState {}

class WeatherSuccess extends WeatherState {
  final WeatherResponseModel model;
  WeatherSuccess(this.model);
}

class WeatherError extends WeatherState {
  final String error;
  WeatherError(this.error);
}
