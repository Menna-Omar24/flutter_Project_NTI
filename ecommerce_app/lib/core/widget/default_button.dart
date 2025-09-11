import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class DefaultButton extends StatelessWidget {
  const DefaultButton(
      {super.key,
      this.textColor = AppColor.whiteColor,
      this.backgroundColor = AppColor.secondaryColor,
      this.onPressed,
      required this.text});
  final void Function()? onPressed;
  final String text;
  final Color textColor;
  final Color backgroundColor;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: DeviceWidthHeight.percentageOfWidth(WidthManager.w207),
      height: DeviceWidthHeight.percentageOfHeight(AppSize.h50),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppRadius.r20,
            ),
          ),
        ),
        child: Text(
          text,
          style: AppTextStyle.medium(
              size: AppTextSize.s24, color: textColor),
        ),
      ),
    );
  }
}
