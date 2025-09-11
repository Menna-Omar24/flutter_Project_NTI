import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:flutter/material.dart';

class CustomWhiteBackground extends StatelessWidget {
  const CustomWhiteBackground({super.key, this.height, this.child});
  final double? height;
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: DeviceWidthHeight.width,
      decoration: BoxDecoration(
        color: AppColor.whiteColor,
        borderRadius: BorderRadius.only(
          topLeft: topRadius(),
          topRight: topRadius(),
        ),
      ),
      child: child,
    );
  }

  Radius topRadius() => Radius.circular(AppRadius.r20);
}
