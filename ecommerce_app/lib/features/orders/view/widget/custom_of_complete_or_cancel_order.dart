import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../data/model/item_model.dart';

class CustomOfCompleteOrCancelTask extends StatelessWidget {
  const CustomOfCompleteOrCancelTask({
    super.key,
    this.isComplete = false,
    this.onTap,
    required this.item,
    required this.date,
  });
  final bool isComplete;
  final void Function()? onTap;
  final ItemModel item;
  final String date;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: DeviceWidthHeight.percentageOfHeight(AppSize.h108),
      child: Row(
        children: [
          InkWell(
            onTap: onTap,
            child: Container(
              clipBehavior: Clip.antiAlias,
              height: DeviceWidthHeight.percentageOfHeight(AppSize.h108),
              width: DeviceWidthHeight.percentageOfWidth(WidthManager.w72),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  AppRadius.r20,
                ),
              ),
              child: FancyShimmerImage(
                shimmerBaseColor: AppColor.greyColor,
                shimmerHighlightColor: AppColor.secondaryColor,
                boxFit: BoxFit.fill,
                imageUrl: item.imagePath,
              ),
            ),
          ),
          SizedBox(
            width: WidthManager.w12,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        item.name,
                        style: AppTextStyle.medium(
                          size: AppTextSize.s20,
                        ),
                        textAlign: TextAlign.start,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        "\$${item.price}",
                        style: AppTextStyle.medium(
                          size: AppTextSize.s20,
                          color: AppColor.secondaryColor,
                        ),
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      date,
                      style: AppTextStyle.light(
                        size: AppTextSize.s14,
                      ),
                    ),
                    Text(
                      "${item.quantity} items",
                      style: AppTextStyle.light(
                        size: AppTextSize.s14,
                      ),
                    ),
                  ],
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SvgPicture.asset(
                      isComplete
                          ? AppAssetSvg.ordercomplete
                          : AppAssetSvg.ordercancel,
                      fit: BoxFit.scaleDown,
                    ),
                    SizedBox(width: WidthManager.w5),
                    Text(
                      isComplete ? "Order delivered" : "Order cancelled",
                      style: AppTextStyle.light(
                        size: AppTextSize.s14,
                        color: AppColor.secondaryColor,
                        height: 1,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
