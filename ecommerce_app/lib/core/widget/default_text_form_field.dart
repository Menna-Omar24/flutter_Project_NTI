import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/text_form_field_cubit/cubit/text_form_field_cubit.dart';

class DefaultTextFormField extends StatelessWidget {
  const DefaultTextFormField({
    super.key,
    required this.hintText,
    this.controller,
    this.validator,
    this.isAuth = false,
    this.keyboardType,
  });
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool isAuth;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TextFormFieldCubit(isAuth: isAuth),
      child: BlocBuilder<TextFormFieldCubit, TextFormFieldState>(
        builder: (context, state) {
          return TextFormField(
            controller: controller,
            validator: validator,
            style: AppTextStyle.regular(
              size: AppTextSize.s20,
            ),
            obscureText: TextFormFieldCubit.get(context).obscure,
            obscuringCharacter: "*",
            keyboardType: keyboardType,
            decoration: InputDecoration(
              contentPadding: AppPadding.textFormFieldPadding,
              filled: true,
              fillColor: AppColor.yellowColor,
              border: outlineInputBoarder(),
              enabledBorder: outlineInputBoarder(),
              focusedBorder:
                  outlineInputBoarder(boarderColor: AppColor.blueColor),
              disabledBorder:
                  outlineInputBoarder(boarderColor: AppColor.greyColor),
              errorBorder:
                  outlineInputBoarder(boarderColor: AppColor.redColor),
              focusedErrorBorder:
                  outlineInputBoarder(boarderColor: AppColor.blueColor),
              hintText: hintText,
              hintStyle: AppTextStyle.thin(
                size: AppTextSize.s20,
              ),
              errorMaxLines: 3,
              errorStyle: AppTextStyle.thin(
                size: AppTextSize.s14,
                color: AppColor.redColor,
                overFow: TextOverflow.visible,
              ),
              suffixIcon: TextFormFieldCubit.get(context).currentIcon(),
            ),
          );
        },
      ),
    );
  }

  OutlineInputBorder outlineInputBoarder(
      {Color boarderColor = AppColor.yellowColor}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.r13),
      borderSide: BorderSide(
        color: boarderColor,
      ),
    );
  }
}
