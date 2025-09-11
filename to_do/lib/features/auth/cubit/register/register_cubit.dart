import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/repo/auth_repo.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitialState());

  static RegisterCubit get(context) => BlocProvider.of(context);

  XFile? image;

  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();

  var formKey = GlobalKey<FormState>();
  bool passwordSecure = true;
  bool confirmPasswordSecure = true;

  final AuthRepo repo = AuthRepo();

  void changePasswordVisibility() {
    passwordSecure = !passwordSecure;
    emit(ChangePasswordVisibility());
  }

  void changeConfirmPasswordVisibility() {
    confirmPasswordSecure = !confirmPasswordSecure;
    emit(ChangeConfirmPasswordVisibility());
  }

  void onRegisterPressed() async {
    if (!formKey.currentState!.validate()) return;

    emit(RegisterLoadingState());
    var response = await repo.register(
      name: name.text,
      email: email.text,
      password: password.text,
    );

    response.fold(
          (String error) => emit(RegisterErrorState(error: error)),
          (user) => emit(RegisterSuccessState(userModel: user)),
    );
  }
}
