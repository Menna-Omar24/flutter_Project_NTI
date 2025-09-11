import 'dart:async';
import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constant/constant.dart';
import '../../../core/utils/app_color.dart';
import '../../../core/utils/app_font_family.dart';
import '../../../core/utils/app_size.dart';
import '../../../core/utils/app_text_size.dart';
import '../../../core/utils/app_text_style.dart';
import '../../../core/helper/app_handel_next_screen.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with TickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;

  late AnimationController _textController;
  late Animation<Offset> _yumOffset;
  late Animation<Offset> _quickOffset;

  @override
  void initState() {
    super.initState();

    _logoController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _logoScale = Tween<double>(begin: 0.6, end: 1.0).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeOutBack,
    ));
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(_logoController);

    _logoController.forward();

    _textController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));

    _yumOffset =
        Tween<Offset>(begin: const Offset(-1, 0), end: Offset.zero).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOut),
    );
    _quickOffset =
        Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOut),
    );

    Future.delayed(const Duration(milliseconds: 1200), () {
      _textController.forward();
    });

    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => handelNextScreen()),
      );
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: _logoScale,
              child: FadeTransition(
                opacity: _logoOpacity,
                child: SvgPicture.asset(
                  AppAssetSvg.logoSplash,
                ),
              ),
            ),
            SizedBox(height: AppSize.h26),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SlideTransition(
                  position: _yumOffset,
                  child: Text(
                    yum,
                    style: AppTextStyle.extraBold(
                      size: AppTextSize.s34,
                      fontFamily: AppFontFamily.poppins,
                      color: AppColor.secondaryColor,
                    ),
                  ),
                ),
                SlideTransition(
                  position: _quickOffset,
                  child: Text(
                    quick,
                    style: AppTextStyle.bold(
                      size: AppTextSize.s34,
                      fontFamily: AppFontFamily.poppins,
                      color: AppColor.whiteColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
