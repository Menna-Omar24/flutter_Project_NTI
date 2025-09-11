import 'package:ecommerce_app/core/helper/app_validator.dart';
import 'package:ecommerce_app/features/auth/signup/cubit/sign_up_cubit/sign_up_state.dart';
import 'package:ecommerce_app/features/auth/signup/data/repo/sign_up_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInit());

  static SignUpCubit get(context) => BlocProvider.of(context);

  // take instance from signup repo

  SignUpRepo repo = SignUpRepo();

  // form State
  GlobalKey<FormState> globalKey = GlobalKey();
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;

  // text form field controller

  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  // validator
  String? confirmPasswordValidator(String? value) {
    return AppValidator.confirmPasswordValidator(
        value, passwordController.text);
  }

  void onTap() async {
    emit(SignUpLoading());
    if (globalKey.currentState!.validate()) {
      var resp = await repo.signUp(
          fullName: fullNameController.text,
          email: emailController.text,
          mobile: phoneNumberController.text,
          password: passwordController.text);
      resp.fold((errMessage) => emit(SignUpError(errorMessage: errMessage)),
          (success) => emit(SignUpSuccess(message: success)));
    } else {
      autoValidateMode = AutovalidateMode.always;
      emit(SignUpNotValidateInput());
    }
  }
}
