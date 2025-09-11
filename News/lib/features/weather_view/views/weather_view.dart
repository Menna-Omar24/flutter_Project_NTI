import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/core/utils/app_assets.dart';
import 'package:news/core/utils/app_padding.dart';
import 'package:news/core/utils/app_route.dart';
import 'package:news/core/utils/app_string.dart';
import 'package:news/core/utils/app_text_style.dart';
import 'package:news/core/widgets/custom_elevated_button.dart';
import 'package:news/core/widgets/custom_svg_wrapper.dart';
import 'package:news/features/home/views/widget/custom_app_bar.dart';
import 'package:news/features/my_location/views/location_view.dart';
import 'package:news/features/weather_view/views/widget/weather_info_item.dart';
import '../../../core/helper/navigation.dart';
import '../cubit/weather_cubit.dart';
import '../cubit/weather_state.dart';

class WeatherView extends StatelessWidget {
  static const String id = AppRoute.weather;

  const WeatherView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WeatherCubit()..getWeather("Cairo"),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: CustomAppBar(),
        ),
        body: BlocBuilder<WeatherCubit, WeatherState>(
          builder: (context, state) {
            if (state is WeatherLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is WeatherError) {
              return Center(child: Text(state.error));
            } else if (state is WeatherSuccess) {
              final weather = state.model;
              return Padding(
                padding: AppPadding.paddingH32V29,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${weather.name} - ${weather.sys?.country ?? ''}",
                      style: AppTextStyle.fs32Fw500CBl,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${weather.main?.temp?.round() ?? '--'}°",
                          style: AppTextStyle.fs48Fw700CBl,
                        ),
                        CustomSvgWrapper(svgPath: AppAssets.sunny),
                      ],
                    ),
                    Text(
                      "${weather.weather?.first.main ?? ''} - ${weather.weather?.first.description ?? ''}",
                      style: AppTextStyle.fs32Fw500CBl,
                    ),
                    Text(
                      "Feels like ${weather.main?.feelsLike?.round() ?? '--'}°",
                      style: AppTextStyle.fs16Fw600CBl,
                    ),
                    const SizedBox(height: 45),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        WeatherInfoItem(
                          value: "${((weather.main?.temp ?? 0) * 9 / 5 + 32).round()}°",
                          label: 'Fahrenheit',
                          svgPath: AppAssets.fahrenheit,
                        ),
                        WeatherInfoItem(
                          value: '${weather.main?.pressure ?? '--'} hPa',
                          label: 'Pressure',
                          svgPath: AppAssets.pressure,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8.95),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        WeatherInfoItem(
                          value: '${weather.clouds?.all ?? '--'}%',
                          label: 'Cloudiness',
                          svgPath: AppAssets.typcnWeatherSunny,
                        ),
                        Padding(
                          padding: EdgeInsets.only(right: 18.0),
                          child: WeatherInfoItem(
                            value: '${weather.main?.humidity ?? '--'}%',
                            label: 'Humidity',
                            svgPath: AppAssets.mdiWeatherHail,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 82.h,),
                    Center(
                      child: CustomElevatedButton(
                        textEleBtn: AppString.changeLocation,
                        svgPath: AppAssets.location,
                        onPressed: () {
                          Navigation.goTo(
                            context,
                            LocationView(),
                            type: NavigationType.push,
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 16.h,),

                  ],
                ),
              );
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }
}

