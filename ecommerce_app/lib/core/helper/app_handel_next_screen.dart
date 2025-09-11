import 'package:ecommerce_app/core/storage/cache_helper.dart';
import 'package:ecommerce_app/core/storage/storage_key.dart';
import 'package:flutter/material.dart';

import '../../features/home/view/home_view.dart';
import '../../features/on_boarding/view/on_boarding_view.dart';
import '../../features/welcome/view/welcome_view.dart';

Widget handelNextScreen() {
  bool? visitOnBoarding =
      CacheHelper().getBool(key: StorageKey.isVisitOnBoarding);
  bool? isLogin = CacheHelper().getBool(key: StorageKey.isLogin);

  if (visitOnBoarding ?? false) {
    if (isLogin ?? false) {
      return HomeView();
    } else {
      return WelcomeView();
    }
  } else {
    return OnBoardingView();
  }
}
