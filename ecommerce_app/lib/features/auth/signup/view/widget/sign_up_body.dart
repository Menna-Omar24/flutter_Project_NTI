import 'package:ecommerce_app/core/constant/constant.dart';
import 'package:ecommerce_app/core/helper/app_message.dart';
import 'package:ecommerce_app/core/helper/app_validator.dart';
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
import 'package:ecommerce_app/core/widget/default_button.dart';
import 'package:ecommerce_app/features/auth/signup/cubit/sign_up_cubit/sign_up_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../login/view/log_in_view.dart';
import '../../cubit/sign_up_cubit/sign_up_cubit.dart';

class SignUpBody extends StatefulWidget {
  const SignUpBody({super.key});

  @override
  State<SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<SignUpBody> with TickerProviderStateMixin {
  late AnimationController _formController;
  late Animation<Offset> _formSlide;
  late Animation<double> _formFade;

  late AnimationController _buttonController;
  late Animation<double> _buttonScale;

  late AnimationController _privacyController;
  late Animation<double> _privacyFade;

  @override
  void initState() {
    super.initState();

    _formController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _formSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _formController, curve: Curves.easeOut));
    _formFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _formController, curve: Curves.easeIn),
    );
    _formController.forward();

    _buttonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _buttonScale = Tween<double>(begin: 0.8, end: 1).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.elasticOut),
    );
    Future.delayed(const Duration(milliseconds: 800), () {
      _buttonController.forward();
    });

    _privacyController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _privacyFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _privacyController, curve: Curves.easeIn),
    );
    Future.delayed(const Duration(milliseconds: 1200), () {
      _privacyController.forward();
    });
  }

  @override
  void dispose() {
    _formController.dispose();
    _buttonController.dispose();
    _privacyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomWhiteBackground(
      height: DeviceWidthHeight.percentageOfHeight(AppSize.h689),
      child: Padding(
        padding: AppPadding.paddingHorizontalBody,
        child: SingleChildScrollView(
          child: BlocConsumer<SignUpCubit, SignUpState>(
            listener: (context, state) {
              if (state is SignUpError) {
                AppMessage.showMessage1(
                  title: LanguageGlobalVar.error.tr,
                  body: state.errorMessage,
                );
              } else if (state is SignUpSuccess) {
                AppMessage.showMessage2(
                  title: LanguageGlobalVar.success.tr,
                  body: state.message,
                );
                AppRoute.navigateToAndNoOptionToBack(LogInView());
              }
            },
            builder: (context, state) {
              return Form(
                key: SignUpCubit.get(context).globalKey,
                autovalidateMode: SignUpCubit.get(context).autoValidateMode,
                child: Column(
                  spacing: AppSize.h22,
                  children: [
                    const SizedBox(height: AppSize.h12),

                    SlideTransition(
                      position: _formSlide,
                      child: FadeTransition(
                        opacity: _formFade,
                        child: Column(
                          children: [
                            CustomTextFieldAndLabel(
                              labelText: LanguageGlobalVar.fullName.tr,
                              hintText: LanguageGlobalVar.enterFullNameHere.tr,
                              controller:
                              SignUpCubit.get(context).fullNameController,
                              validator: AppValidator.fullNameValidator,
                              keyboardType: TextInputType.text,
                            ),
                            CustomTextFieldAndLabel(
                              labelText: LanguageGlobalVar.email.tr,
                              hintText: LanguageGlobalVar.enterEmailHere.tr,
                              controller:
                              SignUpCubit.get(context).emailController,
                              validator: AppValidator.emailValidator,
                              keyboardType: TextInputType.emailAddress,
                            ),
                            CustomTextFieldAndLabel(
                              labelText: LanguageGlobalVar.mobileNumber.tr,
                              hintText: phoneHint,
                              controller: SignUpCubit.get(context)
                                  .phoneNumberController,
                              validator: AppValidator.mobileNumberValidator,
                              keyboardType: TextInputType.phone,
                            ),
                            CustomTextFieldAndLabel(
                              labelText: LanguageGlobalVar.password.tr,
                              hintText: passwordHint,
                              isAuth: true,
                              controller:
                              SignUpCubit.get(context).passwordController,
                              validator: AppValidator.passwordValidator,
                              keyboardType: TextInputType.text,
                            ),
                            CustomTextFieldAndLabel(
                              labelText: LanguageGlobalVar.confirmPassword.tr,
                              hintText: passwordHint,
                              isAuth: true,
                              controller: SignUpCubit.get(context)
                                  .confirmPasswordController,
                              validator: SignUpCubit.get(context)
                                  .confirmPasswordValidator,
                              keyboardType: TextInputType.text,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSize.h15),

                    Center(
                      child: state is SignUpLoading
                          ? const CustomCircleProgressIndicator()
                          : ScaleTransition(
                        scale: _buttonScale,
                        child: DefaultButton(
                          text: LanguageGlobalVar.signUp.tr,
                          onPressed: SignUpCubit.get(context).onTap,
                        ),
                      ),
                    ),

                    FadeTransition(
                      opacity: _privacyFade,
                      child: Padding(
                        padding: const EdgeInsets.only(top: AppSize.h10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              LanguageGlobalVar.privacy1.tr,
                              style: AppTextStyle.thin(size: AppTextSize.s12),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  LanguageGlobalVar.privacy2.tr,
                                  style: AppTextStyle.medium(
                                    size: AppTextSize.s12,
                                    color: AppColor.secondaryColor,
                                  ),
                                ),
                                Text(
                                  LanguageGlobalVar.and.tr,
                                  style: AppTextStyle.thin(
                                    size: AppTextSize.s12,
                                  ),
                                ),
                                Text(
                                  LanguageGlobalVar.privacy3.tr,
                                  style: AppTextStyle.medium(
                                    size: AppTextSize.s12,
                                    color: AppColor.secondaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSize.h12),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
