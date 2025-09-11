import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_font_family.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/features/home/data/model/product_model.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomCardOfItem extends StatelessWidget {
  const CustomCardOfItem({super.key, required this.product});
  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          clipBehavior: Clip.antiAlias,
          height: DeviceWidthHeight.percentageOfHeight(174),
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(
              AppRadius.r35,
            ),
          ),
          child: FancyShimmerImage(
            shimmerBaseColor: AppColor.greyColor,
            shimmerHighlightColor: AppColor.secondaryColor,
            boxFit: BoxFit.fill,
            imageUrl: product.imagePath,
          ),
        ),
        SizedBox(height: AppSize.h10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              spacing: WidthManager.w12,
              children: [
                Text(
                  product.name,
                  style: AppTextStyle.semiBold(
                    size: AppTextSize.s18,
                    fontFamily: AppFontFamily.poppins,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Center(
                  child: Container(
                    height: AppSize.h8,
                    width: WidthManager.w7,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.secondaryColor,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(
                    left: WidthManager.w5,
                    right: WidthManager.w5,
                    top: AppSize.h3,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColor.secondaryColor,
                    borderRadius: BorderRadius.circular(
                      AppRadius.r30,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        product.rating.toString(),
                        style: AppTextStyle.regular(
                          size: AppTextSize.s18,
                          height: 0,
                          color: AppColor.whiteColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(width: WidthManager.w4),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: SvgPicture.asset(
                          AppAssetSvg.star,
                          height: AppSize.h12,
                          fit: BoxFit.fill,
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
            Text(
              "\$${product.price}",
              style: AppTextStyle.regular(
                size: AppTextSize.s20,
                color: AppColor.secondaryColor,
              ),
            )
          ],
        ),
        Text(
          product.description,
          style: AppTextStyle.light(
            size: AppTextSize.s18,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
