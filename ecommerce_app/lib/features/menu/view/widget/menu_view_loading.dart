import 'package:ecommerce_app/core/helper/device_width_height.dart';

import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:flutter/material.dart';

import 'package:shimmer/shimmer.dart';

class MenuViewLoading extends StatelessWidget {
  const MenuViewLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: AppSize.h26,
        ),
        SizedBox(
          height: DeviceWidthHeight.percentageOfHeight(AppSize.h108),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: WidthManager.w5,
                ),
                child: Column(
                  children: [
                    Shimmer.fromColors(
                      baseColor: AppColor.greyColor,
                      highlightColor: AppColor.secondaryColor,
                      child: Container(
                        height: DeviceWidthHeight.percentageOfHeight(
                            AppSize.h90),
                        width: DeviceWidthHeight.percentageOfWidth(
                          WidthManager.w60,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.greyColor,
                          borderRadius: BorderRadius.circular(
                            AppRadius.r30,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: AppSize.h5,
                    ),
                    Shimmer.fromColors(
                      baseColor: AppColor.greyColor,
                      highlightColor: AppColor.secondaryColor,
                      child: Container(
                        height: AppSize.h11,
                        width: WidthManager.w49,
                        color: AppColor.whiteColor,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSize.h12,
          ),
          child: Divider(
            color: AppColor.primaryColor,
          ),
        ),
        Expanded(
          child: Shimmer.fromColors(
            baseColor: AppColor.greyColor,
            highlightColor: AppColor.secondaryColor,
            child: ListView.builder(
              padding: EdgeInsets.all(0),
              itemCount: 4,
              itemBuilder: (context, index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: DeviceWidthHeight.percentageOfHeight(174),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColor.white1Color,
                        borderRadius: BorderRadius.circular(
                          AppRadius.r35,
                        ),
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
                            Container(
                              width: WidthManager.w169,
                              height: AppSize.h27,
                              color: AppColor.whiteColor,
                            ),
                            Center(
                              child: Container(
                                height: AppSize.h5,
                                width: WidthManager.w5,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColor.secondaryColor,
                                ),
                              ),
                            ),
                            Container(
                              width: WidthManager.w34,
                              height: AppSize.h14,
                              padding: EdgeInsets.only(
                                left: WidthManager.w5,
                                right: WidthManager.w5,
                                top: AppSize.h3,
                              ),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColor.whiteColor,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r30,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: WidthManager.w52,
                          height: AppSize.h17,
                          color: AppColor.whiteColor,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: AppSize.h10,
                    ),
                    Container(
                      width: WidthManager.w127,
                      height: AppSize.h11,
                      color: AppColor.whiteColor,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSize.h12,
                      ),
                      child: Divider(
                        color: AppColor.primaryColor,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
