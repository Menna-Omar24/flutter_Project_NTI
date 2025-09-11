import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class AppMessage {
  static void showMessage1({
    required String title,
    required String body,
    IconData? icon = Icons.error,
    Color? colorIcon = AppColor.white1Color,
  }) {
    Get.snackbar(
      title,
      body,
      colorText: AppColor.primaryColor,
      backgroundColor: AppColor.secondaryColor,
      icon: Icon(
        icon,
        color: colorIcon,
      ),
    );
  }

  static void showMessage2({
    required String title,
    required String body,
    IconData? icon = Icons.check,
    Color? colorIcon = AppColor.whiteColor,
  }) {
    Get.showSnackbar(
      GetSnackBar(
        titleText: Text(
          title,
          style: AppTextStyle.regular(
            size: AppTextSize.s18,
            color: AppColor.white1Color,
          ),
        ),
        messageText: Text(
          body,
          style: AppTextStyle.regular(
            size: AppTextSize.s18,
            color: AppColor.white1Color,
          ),
        ),
        backgroundColor: AppColor.secondaryColor,
        icon: Icon(
          icon,
          color: colorIcon,
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
