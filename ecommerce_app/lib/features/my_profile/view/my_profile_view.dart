import 'package:ecommerce_app/core/helper/app_message.dart';
import 'package:ecommerce_app/core/helper/app_validator.dart';
import 'package:ecommerce_app/core/helper/arrow_direction.dart';
import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_circle_progress_indicator.dart';
import 'package:ecommerce_app/core/widget/custom_text_field_and_label.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/core/widget/custom_image_picker.dart';
import 'package:ecommerce_app/core/widget/default_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../cubit/my_profile_cubit.dart';
import '../cubit/my_profile_state.dart';

class MyProfileView extends StatelessWidget {
  const MyProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyProfileCubit(),
      child: Scaffold(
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
            LanguageGlobalVar.myProfile.tr,
            style: AppTextStyle.bold(
              size: AppTextSize.s28,
              color: AppColor.whiteColor,
            ),
          ),
        ),
        body: CustomWhiteBackground(
          child: Padding(
            padding: AppPadding.paddingHorizontalBody,
            child: BlocConsumer<MyProfileCubit, MyProfileState>(
              listener: (context, state) {
                if (state is MyProfileFailing) {
                  AppMessage.showMessage1(
                      title: LanguageGlobalVar.error.tr,
                      body: state.errMessage);
                } else if (state is MyProfileSuccess) {
                  AppMessage.showMessage2(
                      title: LanguageGlobalVar.success.tr,
                      body: state.message);
                }
              },
              builder: (context, state) {
                return Form(
                  key: MyProfileCubit.get(context).globalKey,
                  autovalidateMode:
                      MyProfileCubit.get(context).autovalidateMode,
                  child: Column(
                    spacing: AppSize.h27,
                    children: [
                      SizedBox(),
                      CustomImagePicker(
                        onSelected: MyProfileCubit.get(context).updateImage,
                      ),
                      CustomTextFieldAndLabel(
                        labelText: LanguageGlobalVar.fullName.tr,
                        hintText: LanguageGlobalVar.fullName.tr,
                        validator: AppValidator.fullNameValidator,
                        controller:
                            MyProfileCubit.get(context).fullNameController,
                      ),
                      CustomTextFieldAndLabel(
                        labelText: LanguageGlobalVar.mobileNumber.tr,
                        hintText: LanguageGlobalVar.mobileNumber.tr,
                        validator: AppValidator.mobileNumberValidator,
                        controller:
                            MyProfileCubit.get(context).mobileNumberController,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: AppSize.h10),
                        child: state is MyProfileLoading
                            ? CustomCircleProgressIndicator()
                            : DefaultButton(
                                text: LanguageGlobalVar.update.tr,
                                onPressed: MyProfileCubit.get(context).onTap,
                              ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
