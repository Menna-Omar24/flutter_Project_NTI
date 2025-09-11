import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_carousal_slider.dart';
import 'package:ecommerce_app/core/widget/custom_search_and_card_shopping.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/features/home/view/widget/custom_best_seller_section.dart';
import 'package:ecommerce_app/features/home/view/widget/recommdended_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/cubit/carousal_cubit/caroasl_cubit.dart';
import '../cubit/best_seller_cubit/best_seller_cubit.dart';
import '../cubit/top_rating_cubit/top_rate_cubit.dart';

class HomeDataView extends StatelessWidget {
  const HomeDataView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        BestSellerCubit.get(context).getData();
        CarouselCubit.get(context).getData();
        TopRateCubit.get(context).getDate();
      },
      child: Center(
        child: Column(
          children: [
            Padding(
              padding: AppPadding.paddingHorizontalBody,
              child: SizedBox(
                height: DeviceWidthHeight.percentageOfHeight(AppSize.h180),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomSearchAndCardShopping(),
                      SizedBox(height: AppSize.h16),
                      Text(
                        LanguageGlobalVar.goodMorning.tr,
                        style: AppTextStyle.bold(
                          size: AppTextSize.s32,
                          color: AppColor.white1Color,
                          height: 1,
                        ),
                      ),
                      Text(
                        LanguageGlobalVar.riseandshine.tr,
                        style: AppTextStyle.medium(
                          size: AppTextSize.s16,
                          color: AppColor.secondaryColor,
                          height: 1,
                        ),
                      ),
                      SizedBox(height: AppSize.h17),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: CustomWhiteBackground(
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: AppSize.h34),
                          Padding(
                            padding: AppPadding.paddingHorizontalBody,
                            child: CustomBestSellerSection(),
                          ),
                          SizedBox(height: AppSize.h20),
                          CustomCarouselSlider(),
                          SizedBox(height: AppSize.h20),
                          Padding(
                            padding: AppPadding.paddingHorizontalBody,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  LanguageGlobalVar.recommend.tr,
                                  style: AppTextStyle.medium(
                                    size: AppTextSize.s20,
                                  ),
                                ),
                                SizedBox(height: AppSize.h5),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    RecommendedSections(),
                    SliverToBoxAdapter(
                      child: SizedBox(height: AppSize.h20),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
