import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:flutter/material.dart';

class CustomIconAddOrRemove extends StatelessWidget {
  const CustomIconAddOrRemove(
      {super.key, required this.icon, this.onTap, this.isActive = false});

  final IconData icon;
  final void Function()? onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: AppSize.h26,
        width: WidthManager.w26,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isActive ? AppColor.secondaryColor : AppColor.lightOrangeColor,
        ),
        child: Icon(
          icon,
          color: AppColor.whiteColor,
        ),
      ),
    );
  }
}
