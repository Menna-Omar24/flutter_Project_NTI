import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class CustomButtonOfOrder extends StatelessWidget {
  const CustomButtonOfOrder({
    super.key,
    required this.title,
    required this.isActive,
    this.textSize = AppTextSize.s17,
    this.onTap,
  });
  final String title;
  final bool isActive;
  final double textSize;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: DeviceWidthHeight.percentageOfHeight(AppSize.h28),
        width: DeviceWidthHeight.percentageOfWidth(WidthManager.w104),
        decoration: BoxDecoration(
          color: isActive
              ? AppColor.secondaryColor
              : AppColor.lightOrangeColor,
          borderRadius: BorderRadius.circular(AppRadius.r38),
        ),
        child: Center(
          child: Text(
            title,
            style: AppTextStyle.medium(
              size: textSize,
              color: isActive
                  ? AppColor.whiteColor
                  : AppColor.secondaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
