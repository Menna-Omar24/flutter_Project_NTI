import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class BestSellerSectionLoading extends StatelessWidget {
  const BestSellerSectionLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: DeviceWidthHeight.percentageOfHeight(
        AppSize.h108,
      ),
      child: Shimmer.fromColors(
        baseColor: AppColor.greyColor,
        highlightColor: AppColor.secondaryColor,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsetsDirectional.only(
                end: WidthManager.w12,
              ),
              child: Container(
                width: DeviceWidthHeight.percentageOfWidth(
                  WidthManager.w72,
                ),
                height: DeviceWidthHeight.percentageOfHeight(
                  AppSize.h108,
                ),
                decoration: BoxDecoration(
                  color: AppColor.greyColor,
                  borderRadius: BorderRadius.circular(AppRadius.r20),
                ),
                child: Center(
                  child: Text(
                    "\$priceffffffffffffff",
                    style: AppTextStyle.regular(
                      size: AppTextSize.s12,
                      color: AppColor.green,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            );
          },
          itemCount: 4,
        ),
      ),
    );
  }
}
