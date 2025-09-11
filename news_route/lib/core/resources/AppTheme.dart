import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'ColorManager.dart';

class Apptheme{
  static ThemeData lightTheme =ThemeData(
    appBarTheme: AppBarTheme(
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        color: ColorManager.blackColor,
        fontWeight: FontWeight.w500,
        fontSize: 20.sp
      ),
      centerTitle: true,
      backgroundColor: Colors.transparent
    ),
    textTheme: TextTheme(
      headlineMedium: TextStyle(
        fontSize: 24.sp,
        fontWeight: FontWeight.w500,
        color: ColorManager.blackColor
      ),
      titleMedium: TextStyle(
          fontSize: 24.sp,
          fontWeight: FontWeight.w500,
          color: ColorManager.whiteColor
      )
    ),
    colorScheme: ColorScheme.fromSeed(
        seedColor: ColorManager.blackColor,
        primary: ColorManager.blackColor,
      secondary: ColorManager.whiteColor
    )
  );
}