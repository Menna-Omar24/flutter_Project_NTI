

import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repo/weather_repo.dart';
import 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit() : super(WeatherInitial());

  static WeatherCubit get(context) => BlocProvider.of(context);

  final WeatherRepo _repo = WeatherRepo();

  Future<void> getWeather(String city) async {
    emit(WeatherLoading());
    var response = await _repo.getCurrentWeather(city);
    response.fold(
          (error) => emit(WeatherError(error)),
          (model) => emit(WeatherSuccess(model)),
    );
  }
}
