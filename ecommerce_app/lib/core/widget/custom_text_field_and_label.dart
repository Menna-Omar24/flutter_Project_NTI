import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/default_text_form_field.dart';
import 'package:flutter/material.dart';

class CustomTextFieldAndLabel extends StatelessWidget {
  const CustomTextFieldAndLabel(
      {super.key,
      required this.labelText,
      required this.hintText,
      this.controller,
      this.validator,
      this.isAuth = false,
      this.keyboardType});

  final String labelText;
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool isAuth;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSize.h5,
      children: [
        Text(
          labelText,
          style: AppTextStyle.medium(size: AppTextSize.s20),
        ),
        DefaultTextFormField(
          hintText: hintText,
          controller: controller,
          validator: validator,
          isAuth: isAuth,
          keyboardType: keyboardType,
        ),
      ],
    );
  }
}
