import 'package:ecommerce_app/core/constant/constant.dart';
import 'package:ecommerce_app/core/helper/arrow_direction.dart';
import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../cubit/setting_cubit/setting_cubit.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SettingCubit(),
      child: Builder(builder: (context) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppColor.primaryColor,
            toolbarHeight: DeviceWidthHeight.percentageOfHeight(
              AppSize.h129,
            ),
            leading: InkWell(
              onTap: () {
                AppRoute.backFrom();
              },
              child: SvgPicture.asset(
                ArrowDirection.arrowDirectionEnLeft(),
                fit: BoxFit.scaleDown,
              ),
            ),
            centerTitle: true,
            title: Text(
              LanguageGlobalVar.settings.tr,
              style: AppTextStyle.bold(
                size: AppTextSize.s28,
                color: AppColor.whiteColor,
              ),
            ),
          ),
          body: CustomWhiteBackground(
            child: Padding(
              padding: AppPadding.paddingHorizontalBody,
              child: Column(
                children: [
                  SizedBox(height: AppSize.h37),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        LanguageGlobalVar.language.tr,
                        style: AppTextStyle.medium(
                          size: AppTextSize.s24,
                        ),
                      ),
                      Row(
                        children: [
                          InkWell(
                            onTap: SettingCubit.get(context)
                                .changeLanguageToArabic,
                            child: Container(
                              height: AppSize.h44,
                              width: WidthManager.w50,
                              decoration: BoxDecoration(
                                color: AppColor.primaryColor,
                                borderRadius: BorderRadiusDirectional.only(
                                  topStart: Radius.circular(
                                    AppRadius.r10,
                                  ),
                                  bottomStart: Radius.circular(
                                    AppRadius.r10,
                                  ),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  ar,
                                  style: AppTextStyle.medium(
                                    size: AppTextSize.s20,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: SettingCubit.get(context)
                                .changeLanguageToEnglish,
                            child: Container(
                              height: AppSize.h44,
                              width: WidthManager.w50,
                              decoration: BoxDecoration(
                                color: AppColor.secondaryColor,
                                borderRadius: BorderRadiusDirectional.only(
                                  topEnd: Radius.circular(
                                    AppRadius.r10,
                                  ),
                                  bottomEnd: Radius.circular(
                                    AppRadius.r10,
                                  ),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  en,
                                  style: AppTextStyle.medium(
                                    size: AppTextSize.s20,
                                    color: AppColor.whiteColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
