import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do/features/auth/data/model/user_model.dart';
import 'package:to_do/features/auth/data/repo/auth_repo.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState());

  static LoginCubit get(context) => BlocProvider.of(context);

  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  var formKey = GlobalKey<FormState>();
  bool passwordSecure = true;

  final AuthRepo repo = AuthRepo();

  void changePasswordVisibility() {
    passwordSecure = !passwordSecure;
    emit(LoginChangePasswordVisibility());
  }

  void login() async {
    if (!formKey.currentState!.validate()) return;

    emit(LoginLoadingState());
    var response = await repo.login(
      email: email.text,
      password: password.text,
    );

    response.fold(
          (String error) => emit(LoginErrorState(error: error)),
          (UserModel user) => emit(LoginSuccessState(userModel: user)),
    );
  }
}
