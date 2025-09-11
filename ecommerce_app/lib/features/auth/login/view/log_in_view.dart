import 'package:ecommerce_app/core/helper/arrow_direction.dart';
import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/features/auth/login/view/widget/log_in_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../welcome/view/welcome_view.dart';
import '../cubit/login_cubit/login_cubit.dart';

class LogInView extends StatelessWidget {
  const LogInView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          AppRoute.navigateToAndNoOptionToBack(WelcomeView());
        },
        child: Scaffold(
          appBar: AppBar(
            toolbarHeight: DeviceWidthHeight.percentageOfHeight(
              AppSize.h163,
            ),
            backgroundColor: AppColor.primaryColor,
            centerTitle: true,
            title: Text(
              LanguageGlobalVar.loginTitle.tr,
              style: AppTextStyle.bold(
                size: AppTextSize.s28,
                color: AppColor.white1Color,
              ),
            ),
            leading: InkWell(
              onTap: () {
                AppRoute.navigateToAndNoOptionToBack(WelcomeView());
              },
              child: SvgPicture.asset(
                ArrowDirection.arrowDirectionEnLeft(),
                fit: BoxFit.scaleDown,
              ),
            ),
          ),
          body: const AnimatedSwitcher(
            duration: Duration(milliseconds: 500),
            child: LogInBody(),
          ),
        ),
      ),
    );
  }
}
