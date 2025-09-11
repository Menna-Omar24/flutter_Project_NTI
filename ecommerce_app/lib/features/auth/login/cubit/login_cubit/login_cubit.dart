import 'package:ecommerce_app/core/storage/cache_helper.dart';
import 'package:ecommerce_app/core/storage/storage_key.dart';
import 'package:ecommerce_app/features/auth/login/data/repo/login_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInit());
  static LoginCubit get(context) => BlocProvider.of(context);

  LoginRepo repo = LoginRepo();

  GlobalKey<FormState> globalKey = GlobalKey();
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void onTap() async {
    emit(LoginLoading());

    if (globalKey.currentState!.validate()) {
      var response = await repo.login(
          email: emailController.text, password: passwordController.text);
      response.fold((errMessage) => emit(LoginError(errorMessage: errMessage)),
          (r) async {
        CacheHelper cacheHelper = CacheHelper();
        await cacheHelper.saveData(key: StorageKey.isLogin, value: true);
        if (!isClosed) {
          emit(LoginSuccess());
        }
      });
    } else {
      autoValidateMode = AutovalidateMode.always;
      emit(LoginNotValidateInput());
    }
  }
}
