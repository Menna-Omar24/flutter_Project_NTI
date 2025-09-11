import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/features/menu/data/model/category_model.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';

class CustomCardCategory extends StatelessWidget {
  const CustomCardCategory({
    super.key,
    required this.isActive,
    required this.categoryModel,
  });
  final bool isActive;
  final CategoryModel categoryModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
            width: DeviceWidthHeight.percentageOfWidth(
              WidthManager.w49,
            ),
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            decoration: BoxDecoration(
              color: isActive
                  ? AppColor.primaryColor
                  : AppColor.yellowColor,
              borderRadius: BorderRadius.circular(
                AppRadius.r30,
              ),
            ),
            child: FancyShimmerImage(
              shimmerBaseColor: AppColor.greyColor,
              shimmerHighlightColor: AppColor.secondaryColor,
              height: DeviceWidthHeight.percentageOfHeight(AppSize.h44),
              boxFit: BoxFit.fill,
              imageUrl: categoryModel.imagePath,
            )),
        Text(
          categoryModel.title,
          style: AppTextStyle.regular(size: AppTextSize.s16),
        )
      ],
    );
  }
}
