import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../menu/view/menu_view.dart';
import '../../../profile/view/profile_view.dart';
import '../../view/home_data_view.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  static HomeCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;

  List<Widget> screensList = const [
    HomeDataView(),
    MenuView(),
    ProfileView(),
  ];

  void changeCurrentIndex(int index) {
    currentIndex = index;
    emit(HomeChangePage());
  }

  Color iconColor(int index) {
    return index == currentIndex
        ? AppColor.primaryColor
        : AppColor.whiteColor;
  }

  Widget currentPage() {
    return screensList[currentIndex];
  }
}
