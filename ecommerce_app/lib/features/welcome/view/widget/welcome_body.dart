// welcome_body.dart
import 'package:ecommerce_app/core/constant/constant.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_font_family.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/default_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../auth/login/view/log_in_view.dart';
import '../../../auth/signup/view/sign_up_view.dart';

class WelcomeBody extends StatefulWidget {
  const WelcomeBody({super.key});

  @override
  State<WelcomeBody> createState() => _WelcomeBodyState();
}

class _WelcomeBodyState extends State<WelcomeBody>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<Offset> _logoSlide;
  late Animation<double> _logoFade;

  late AnimationController _textController;
  late Animation<double> _textScale;

  late AnimationController _descController;
  late Animation<double> _descFade;

  late AnimationController _buttonController;
  late Animation<Offset> _buttonSlide;

  @override
  void initState() {
    super.initState();

    // Logo Animation
    _logoController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _logoSlide = Tween<Offset>(begin: const Offset(0, -1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _logoController, curve: Curves.easeOut));
    _logoFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _logoController, curve: Curves.easeIn));
    _logoController.forward();

    // Text Animation
    _textController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _textScale = Tween<double>(begin: 0.7, end: 1).animate(
        CurvedAnimation(parent: _textController, curve: Curves.elasticOut));
    Future.delayed(const Duration(milliseconds: 400), () {
      _textController.forward();
    });

    // Description Animation
    _descController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _descFade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _descController, curve: Curves.easeIn));
    Future.delayed(const Duration(milliseconds: 800), () {
      _descController.forward();
    });

    // Buttons Animation
    _buttonController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _buttonSlide = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _buttonController, curve: Curves.easeOut));
    Future.delayed(const Duration(milliseconds: 1200), () {
      _buttonController.forward();
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _descController.dispose();
    _buttonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Spacer(flex: 2),
        SlideTransition(
          position: _logoSlide,
          child: FadeTransition(
            opacity: _logoFade,
            child: SvgPicture.asset(AppAssetSvg.logo),
          ),
        ),
        const SizedBox(height: AppSize.h27),
        ScaleTransition(
          scale: _textScale,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                yum,
                style: AppTextStyle.extraBold(
                  size: AppTextSize.s35,
                  fontFamily: AppFontFamily.poppins,
                  color: AppColor.primaryColor,
                ),
              ),
              Text(
                quick,
                style: AppTextStyle.bold(
                  size: AppTextSize.s35,
                  fontFamily: AppFontFamily.poppins,
                  color: AppColor.whiteColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSize.h30),
        FadeTransition(
          opacity: _descFade,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: WidthManager.w49),
            child: Text(
              LanguageGlobalVar.welcomeDesc.tr,
              style: AppTextStyle.medium(
                size: AppTextSize.s18,
                color: AppColor.whiteColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        const SizedBox(height: AppSize.h44),

        SlideTransition(
          position: _buttonSlide,
          child: Column(
            children: [
              DefaultButton(
                text: LanguageGlobalVar.login.tr,
                backgroundColor: AppColor.primaryColor,
                textColor: AppColor.secondaryColor,
                onPressed: () {
                  AppRoute.navigateToAndNoOptionToBack(LogInView());
                },
              ),
              const SizedBox(height: AppSize.h4),
              DefaultButton(
                text: LanguageGlobalVar.signUp.tr,
                backgroundColor: AppColor.yellowColor,
                textColor: AppColor.secondaryColor,
                onPressed: () {
                  AppRoute.navigateToAndNoOptionToBack(SignUpView());
                },
              ),
            ],
          ),
        ),

        const Spacer(flex: 1),
      ],
    );
  }
}
