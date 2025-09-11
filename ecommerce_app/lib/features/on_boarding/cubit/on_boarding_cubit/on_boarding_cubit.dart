import 'dart:developer';

import 'package:ecommerce_app/core/helper/arrow_direction.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/storage/cache_helper.dart';
import 'package:ecommerce_app/core/storage/storage_key.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../welcome/view/welcome_view.dart';
import 'on_boarding_state.dart';

class OnBoardingCubit extends Cubit<OnBoardingState> {
  OnBoardingCubit() : super(OnBoardingInit());
  static OnBoardingCubit get(context) => BlocProvider.of(context);
  PageController pageController = PageController();

  void goToNextPage() {
    int currentIndex = pageController.page?.round() ?? 0;
    log(currentIndex.toString());
    if (currentIndex < 2) {
      pageController.animateToPage(
        currentIndex + 1,
        duration: Duration(milliseconds: 650),
        curve: Curves.linear,
      );
      // pageController.jumpToPage(currentIndex + 1);
    } else {
      goToWelcomScreen();
    }
  }

  void goToWelcomScreen() async {
    // toDo go to wellocm screen
    CacheHelper cacheHelper = CacheHelper();
    await cacheHelper.saveData(key: StorageKey.isVisitOnBoarding, value: true);
    AppRoute.navigateToAndNoOptionToBack(WelcomeView());
  }

  String arrowDirection() {
    return ArrowDirection.arrowDirectionEnRight();
  }
}
