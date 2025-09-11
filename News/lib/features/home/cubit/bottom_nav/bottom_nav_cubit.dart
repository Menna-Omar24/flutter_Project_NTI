import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/features/home/cubit/bottom_nav/bottom_nav_state.dart';
import 'package:news/features/home/views/home_view.dart';

import '../../../bookmark/view/book_mark_view.dart';
import '../../../explore/views/explore_view.dart';
import '../../../news/views/news_view.dart';
import '../../../weather_view/views/weather_view.dart';

class BottomNavCubit extends Cubit<BottomNavState> {
  BottomNavCubit() : super(BottomNavInitialState());

  static BottomNavCubit get(BuildContext context) =>
      BlocProvider.of<BottomNavCubit>(context);

  int currentIndex = 0;

  final List<Widget> screens = [
    const HomeView(),
    const NewsView(),
    ExploreView(),
    const BookMarkView(),
    const WeatherView(),
  ];

  void changeIndex(int index) {
    if (currentIndex != index) {
      currentIndex = index;
      emit(BottomNavChangeState(currentIndex));
    }
  }
}
