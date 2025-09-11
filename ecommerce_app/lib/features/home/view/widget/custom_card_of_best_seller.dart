import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/features/home/data/model/product_model.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';

class CustomCardOfBestSeller extends StatelessWidget {
  const CustomCardOfBestSeller({
    super.key,
    required this.product,
  });
  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          clipBehavior: Clip.antiAlias,
          width: DeviceWidthHeight.percentageOfWidth(
            WidthManager.w72,
          ),
          height: DeviceWidthHeight.percentageOfHeight(
            AppSize.h108,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.r20),
          ),
          child: FancyShimmerImage(
            shimmerBaseColor: AppColor.greyColor,
            shimmerHighlightColor: AppColor.secondaryColor,
            errorWidget: Icon(
              Icons.close,
              color: AppColor.redColor,
            ),
            imageUrl: product.imagePath,
          ),
        ),
        PositionedDirectional(
          end: 0,
          bottom: AppSize.h12,
          child: Container(
            padding: EdgeInsetsDirectional.only(
              start: WidthManager.w7,
              end: WidthManager.w4,
            ),
            decoration: BoxDecoration(
              color: AppColor.secondaryColor,
              borderRadius: BorderRadiusDirectional.only(
                topStart: Radius.circular(AppRadius.r10),
                bottomStart: Radius.circular(AppRadius.r10),
              ),
            ),
            child: Text(
              "\$${product.price}",
              style: AppTextStyle.regular(
                size: AppTextSize.s12,
                color: AppColor.whiteColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ListOfBestSeller extends StatelessWidget {
  const ListOfBestSeller({super.key, required this.data});
  final List<ProductModel> data;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: DeviceWidthHeight.percentageOfHeight(
        AppSize.h108,
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return CustomCardOfBestSeller(
            product: data[index],
          );
        },
        separatorBuilder: (context, index) => SizedBox(
          width: WidthManager.w12,
        ),
        itemCount: data.length,
      ),
    );
  }
}
