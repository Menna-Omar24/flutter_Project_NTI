import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:flutter/material.dart';

class CustomIndicator extends StatelessWidget {
  const CustomIndicator(
      {super.key, required this.itemCount, required this.currentIndex});
  final int itemCount;
  final int currentIndex;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: WidthManager.w4,
      children: List.generate(
        itemCount,
        (index) => CustomItemIndicator(
          isActive: currentIndex == index,
        ),
      ),
    );
  }
}

class CustomItemIndicator extends StatelessWidget {
  const CustomItemIndicator({super.key, required this.isActive});
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 750),
      width: DeviceWidthHeight.percentageOfWidth(WidthManager.w20),
      height: DeviceWidthHeight.percentageOfHeight(AppSize.h4),
      decoration: BoxDecoration(
        color:
            isActive ? AppColor.secondaryColor : AppColor.yellowColor,
        borderRadius: BorderRadius.circular(AppRadius.r12),
      ),
    );
  }
}
