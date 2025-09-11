import 'package:ecommerce_app/features/splash/view/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import '../helper/get_current_language.dart';
import '../localization/languages.dart';
import '../utils/app_color.dart';
import '../utils/app_font_family.dart';

class YumQuick extends StatelessWidget {
  const YumQuick({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      translations: Languages(),
      locale: getCurrentLanguage(),
      title: 'YumQuick',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColor.primaryColor,
        fontFamily: AppFontFamily.leagueSpartan,
        useMaterial3: true,
      ),
      home: SplashView(),
    );
  }
}
