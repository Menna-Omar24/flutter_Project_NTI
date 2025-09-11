import 'package:ecommerce_app/core/constant/constant.dart';
import 'package:ecommerce_app/core/helper/app_message.dart';
import 'package:ecommerce_app/core/helper/app_validator.dart';
import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_circle_progress_indicator.dart';
import 'package:ecommerce_app/core/widget/custom_text_field_and_label.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/core/widget/default_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../../home/view/home_view.dart';
import '../../cubit/login_cubit/login_cubit.dart';
import '../../cubit/login_cubit/login_state.dart';

class LogInBody extends StatefulWidget {
  const LogInBody({super.key});

  @override
  State<LogInBody> createState() => _LogInBodyState();
}

class _LogInBodyState extends State<LogInBody> with TickerProviderStateMixin {
  late AnimationController _titleController;
  late Animation<Offset> _titleSlide;
  late Animation<double> _titleFade;

  late AnimationController _fieldController;
  late Animation<Offset> _fieldSlide;

  late AnimationController _buttonController;
  late Animation<double> _buttonScale;

  @override
  void initState() {
    super.initState();
    _titleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _titleController, curve: Curves.easeOut));
    _titleFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _titleController, curve: Curves.easeIn),
    );
    _titleController.forward();

    _fieldController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fieldSlide = Tween<Offset>(
      begin: const Offset(-1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _fieldController, curve: Curves.easeOut));
    Future.delayed(const Duration(milliseconds: 400), () {
      _fieldController.forward();
    });
    _buttonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _buttonScale = Tween<double>(begin: 0.8, end: 1).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.elasticOut),
    );
    Future.delayed(const Duration(milliseconds: 900), () {
      _buttonController.forward();
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _fieldController.dispose();
    _buttonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomWhiteBackground(
      height: DeviceWidthHeight.percentageOfHeight(
        AppSize.h689,
      ),
      child: Padding(
        padding: AppPadding.authBodyPadding,
        child: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is LoginError) {
              AppMessage.showMessage1(
                title: LanguageGlobalVar.error.tr,
                body: state.errorMessage,
              );
            } else if (state is LoginSuccess) {
              AppRoute.navigateToAndNoOptionToBack(HomeView());
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Form(
                key: LoginCubit.get(context).globalKey,
                autovalidateMode: LoginCubit.get(context).autoValidateMode,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSize.h22,
                  children: [
                    // Welcome Title
                    SlideTransition(
                      position: _titleSlide,
                      child: FadeTransition(
                        opacity: _titleFade,
                        child: Text(
                          LanguageGlobalVar.welcome.tr,
                          style: AppTextStyle.semiBold(
                            size: AppTextSize.s24,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(),
                    SlideTransition(
                      position: _fieldSlide,
                      child: Column(
                        children: [
                          CustomTextFieldAndLabel(
                            labelText: LanguageGlobalVar.email.tr,
                            hintText: LanguageGlobalVar.enterEmailHere.tr,
                            controller: LoginCubit.get(context).emailController,
                            validator: AppValidator.emailValidator,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          CustomTextFieldAndLabel(
                            labelText: LanguageGlobalVar.password.tr,
                            hintText: passwordHint,
                            isAuth: true,
                            controller: LoginCubit.get(context).passwordController,
                            validator: AppValidator.passwordValidator,
                            keyboardType: TextInputType.text,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: AppSize.h15),

                    // Button with Scale Animation
                    Center(
                      child: state is LoginLoading
                          ? const CustomCircleProgressIndicator()
                          : ScaleTransition(
                        scale: _buttonScale,
                        child: DefaultButton(
                          text: LanguageGlobalVar.login.tr,
                          onPressed: LoginCubit.get(context).onTap,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
