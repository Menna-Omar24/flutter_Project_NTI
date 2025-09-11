import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do/core/utils/app_assets.dart';
import 'package:to_do/core/utils/app_padding.dart';
import 'package:to_do/core/utils/app_route.dart';
import 'package:to_do/core/utils/app_size.dart';
import 'package:to_do/core/widget/custom_elevated_button.dart';
import 'package:to_do/core/widget/custom_svg_wrapper.dart';
import 'package:to_do/core/widget/custom_text_form_field.dart';
import 'package:to_do/core/widget/default_flag.dart';
import 'package:to_do/features/auth/views/register_view.dart';
import 'package:to_do/features/auth/views/widget/custom_row.dart';

import '../../../core/helper/navigator.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/app_string.dart';
import '../../../core/helper/validator.dart';
import '../../home/view/home_view.dart';
import '../cubit/login/login_cubit.dart';
import '../cubit/login/login_state.dart';

class LoginView extends StatelessWidget {
  static String id = AppRoute.login;

  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => LoginCubit(),
      child: Scaffold(
        body: BlocConsumer<LoginCubit, LoginState>(
          listenWhen: (previous, current) =>
          current is LoginSuccessState || current is LoginErrorState,
          listener: (context, state) {
            if (state is LoginSuccessState) {
              Navigation.goTo(
                context,
                const HomeView(),
                type: NavigationType.pushAndRemoveUntil,
              );
            } else if (state is LoginErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: AppColors.red,
                  content: Text(
                    state.error,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            var cubit = LoginCubit.get(context);
            return SingleChildScrollView(
              child: Column(
                children: [
                  const DefaultFlag(),
                  SizedBox(height: AppSize.h23),
                  Padding(
                    padding: AppPadding.defaultPadding,
                    child: Form(
                      key: cubit.formKey,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      child: Column(
                        children: [
                          CustomTextFormField(
                            validator: AppValidator.validateEmail,
                            controller: cubit.email,
                            prefixIcon: IconButton(
                              onPressed: null,
                              icon: CustomSvgWrapper(path: AppAssets.email),
                            ),
                            hintText: AppString.hintTextEmail,
                          ),
                          SizedBox(height: AppSize.h10),
                          CustomTextFormField(
                            validator: AppValidator.validatePassword,
                            controller: cubit.password,
                            prefixIcon: IconButton(
                              onPressed: null,
                              icon: CustomSvgWrapper(path: AppAssets.password),
                            ),
                            suffixIcon: IconButton(
                              onPressed: cubit.changePasswordVisibility,
                              icon: CustomSvgWrapper(
                                path: cubit.passwordSecure
                                    ? AppAssets.unLock
                                    : AppAssets.lock,
                              ),
                            ),
                            obscureText: cubit.passwordSecure,
                            hintText: AppString.hintTextPassword,
                          ),
                          SizedBox(height: AppSize.h23),
                          state is LoginLoadingState
                              ? const CircularProgressIndicator()
                              : CustomElevatedButton(
                            text: AppString.elevateLogin,
                            onPressed: () {
                              if (cubit.formKey.currentState!
                                  .validate()) {
                                cubit.login();
                              }
                            },
                          ),
                          SizedBox(height: AppSize.h40_99),
                          CustomRow(
                            text: AppString.doNotHaveAnAccount,
                            textButton: AppString.elevateRegister,
                            onPressed: () =>
                                Navigation.goTo(context, const RegisterView()),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
