import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/model/my_card_model.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class CustomCartOfConfirmOrder extends StatelessWidget {
  const CustomCartOfConfirmOrder({super.key, required this.card});
  final MyCardModel card;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: DeviceWidthHeight.percentageOfHeight(
        AppSize.h80,
      ),
      child: Row(
        children: [
          Container(
            clipBehavior: Clip.antiAlias,
            height: DeviceWidthHeight.percentageOfHeight(
              AppSize.h80,
            ),
            width: DeviceWidthHeight.percentageOfWidth(
              WidthManager.w98,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                AppRadius.r20,
              ),
            ),
            child: Image.network(
              card.product.imagePath,
              fit: BoxFit.fill,
            ),
          ),
          SizedBox(width: WidthManager.w12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  card.product.name,
                  style: AppTextStyle.medium(
                    size: AppTextSize.s20,
                  ),
                ),
                SizedBox(
                  height: AppSize.h5,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${card.count} items",
                      style: AppTextStyle.light(
                        size: AppTextSize.s14,
                        color: AppColor.greyColor,
                      ),
                    ),
                    Text(
                      "\$${card.product.price}",
                      style: AppTextStyle.medium(
                        size: AppTextSize.s20,
                        color: AppColor.secondaryColor,
                      ),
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
