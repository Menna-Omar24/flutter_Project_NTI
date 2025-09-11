import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_font_family.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_indicator.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/features/on_boarding/data/model/on_boarding_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../cubit/on_boarding_cubit/on_boarding_cubit.dart';
import 'on_boarding_button.dart';

class CustomCardOfOnBoarding extends StatefulWidget {
  const CustomCardOfOnBoarding({
    super.key,
    required this.onBoardingModel,
    required this.index,
    required this.lenght,
  });

  final OnBoardingModel onBoardingModel;
  final int index;
  final int lenght;

  @override
  State<CustomCardOfOnBoarding> createState() => _CustomCardOfOnBoardingState();
}

class _CustomCardOfOnBoardingState extends State<CustomCardOfOnBoarding>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant CustomCardOfOnBoarding oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index) {
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          widget.onBoardingModel.image,
          fit: BoxFit.fill,
          width: DeviceWidthHeight.width,
        ),
        Positioned(
          bottom: 0,
          child: CustomWhiteBackground(
            height: DeviceWidthHeight.percentageOfHeight(
              AppSize.h338,
            ),
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: AppSize.h20,
                  children: [
                    SvgPicture.asset(widget.onBoardingModel.icon),
                    Text(
                      widget.onBoardingModel.title,
                      style: AppTextStyle.black(
                        size: AppTextSize.s24,
                        fontFamily: AppFontFamily.inter,
                        color: AppColor.secondaryColor,
                      ),
                    ),
                    Text(
                      widget.onBoardingModel.description,
                      style: AppTextStyle.medium(
                        size: AppTextSize.s16,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: AppSize.h5),
                      child: CustomIndicator(
                        itemCount: widget.lenght,
                        currentIndex: widget.index,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: AppSize.h5),
                      child: OnBoardingButton(
                        text: LanguageGlobalVar.next.tr,
                        onPressed:
                        OnBoardingCubit.get(context).goToNextPage,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        PositionedDirectional(
          end: WidthManager.w20,
          top: AppSize.h20,
          child: SafeArea(
            child: InkWell(
              onTap: OnBoardingCubit.get(context).goToWelcomScreen,
              child: Row(
                children: [
                  Text(
                    LanguageGlobalVar.skip.tr,
                    style: AppTextStyle.semiBold(
                      size: AppTextSize.s15,
                      color: AppColor.secondaryColor,
                    ),
                  ),
                  SizedBox(width: WidthManager.w7),
                  SvgPicture.asset(
                    OnBoardingCubit.get(context).arrowDirection(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
