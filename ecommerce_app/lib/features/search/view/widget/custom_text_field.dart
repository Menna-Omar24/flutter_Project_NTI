import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, this.onSubmitted, this.onChanged});
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: DeviceWidthHeight.percentageOfWidth(WidthManager.w282),
      height: DeviceWidthHeight.percentageOfHeight(AppSize.h37),
      child: InkWell(
        onTap: () {},
        child: TextField(
          onChanged: onChanged,
          onSubmitted: onSubmitted,
          style: AppTextStyle.light(
            size: AppTextSize.s18,
            color: AppColor.grey1Color,
          ),
          cursorHeight: AppSize.h15,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColor.whiteColor,
            hintText: LanguageGlobalVar.search.tr,
            hintStyle: AppTextStyle.light(
              size: AppTextSize.s12,
              color: AppColor.grey1Color,
            ),
            enabledBorder: outlineInputBorder(),
            focusedBorder: outlineInputBorder(color: AppColor.blueColor),
            errorBorder: outlineInputBorder(color: AppColor.redColor),
            focusedErrorBorder:
                outlineInputBorder(color: AppColor.blueColor),
            disabledBorder: outlineInputBorder(),
          ),
        ),
      ),
    );
  }

  OutlineInputBorder outlineInputBorder(
      {Color color = AppColor.whiteColor}) {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: color,
        width: 1,
      ),
      borderRadius: BorderRadius.circular(
        AppRadius.r30,
      ),
    );
  }
}
