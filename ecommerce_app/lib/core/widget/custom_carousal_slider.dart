import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_indicator.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shimmer/shimmer.dart';

import '../cubit/carousal_cubit/caroasl_cubit.dart';
import '../cubit/carousal_cubit/carosal_state.dart';

class CustomCarouselSlider extends StatelessWidget {
  const CustomCarouselSlider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CarouselCubit, CarouselState>(
      builder: (context, state) {
        if (state is CarouselGetDataLoading) {
          return Padding(
            padding: AppPadding.paddingHorizontalBody,
            child: Center(
                child: SizedBox(
              height: DeviceWidthHeight.percentageOfHeight(AppSize.h135),
              child: Shimmer.fromColors(
                baseColor: AppColor.greyColor,
                highlightColor: AppColor.secondaryColor,
                child: SvgPicture.asset(
                  AppAssetSvg.sliderBg,
                  fit: BoxFit.fill,
                  width: double.infinity,
                ),
              ),
            )),
          );
        } else if (state is CarouselGetDataFailure) {
          return Padding(
            padding: AppPadding.paddingHorizontalBody,
            child: SizedBox(
              height: DeviceWidthHeight.percentageOfHeight(AppSize.h135),
              child: Center(
                child: Text(
                  state.errMessage,
                  style: AppTextStyle.bold(
                      size: AppTextSize.s18, color: AppColor.redColor),
                ),
              ),
            ),
          );
        }
        return Column(
          children: [
            SizedBox(
              height: DeviceWidthHeight.percentageOfHeight(AppSize.h135),
              child: PageView.builder(
                onPageChanged: CarouselCubit.get(context).onIndexChage,
                controller: CarouselCubit.get(context).pageController,
                itemCount: CarouselCubit.get(context).getLenght(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: AppPadding.paddingHorizontalBody,
                    child: Stack(
                      children: [
                        SvgPicture.asset(
                          AppAssetSvg.sliderBg,
                          fit: BoxFit.fill,
                          width: double.infinity,
                        ),
                        Positioned.fill(
                          child: Row(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: WidthManager.w12),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Center(
                                        child: Text(
                                          CarouselCubit.get(context)
                                              .data[index]
                                              .title,
                                          style: AppTextStyle.regular(
                                            size: AppTextSize.s16,
                                            color: AppColor.whiteColor,
                                            height: 1,
                                          ),
                                          textAlign: TextAlign.center,
                                          maxLines: 2,
                                        ),
                                      ),
                                      SizedBox(height: 12,),
                                      Text(
                                        CarouselCubit.get(context)
                                            .data[index]
                                            .description,
                                        style: AppTextStyle.bold(
                                          size: AppTextSize.s28,
                                          color: AppColor.whiteColor,
                                          height: 1,
                                        ),
                                        maxLines: 2,
                                        textAlign: TextAlign.center,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadiusDirectional.only(
                                      topEnd: Radius.circular(
                                        AppRadius.r20,
                                      ),
                                      bottomEnd: Radius.circular(
                                        AppRadius.r20,
                                      ),
                                    ),
                                  ),
                                  child: FancyShimmerImage(
                                    shimmerBaseColor: AppColor.greyColor,
                                    shimmerHighlightColor:
                                        AppColor.secondaryColor,
                                    height: DeviceWidthHeight.percentageOfHeight(
                                        AppSize.h135),
                                    imageUrl: CarouselCubit.get(context)
                                        .data[index]
                                        .imagePath,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(
              height: AppSize.h5,
            ),
            BlocBuilder<CarouselCubit, CarouselState>(
              builder: (context, state) {
                return CustomIndicator(
                  itemCount: CarouselCubit.get(context).data.length <= 5
                      ? CarouselCubit.get(context).data.length
                      : 5,
                  currentIndex: CarouselCubit.get(context).getCurrentIndex(),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
