import 'package:ecommerce_app/core/helper/app_message.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/features/home/data/model/product_model.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../cubit/top_rating_cubit/top_rate_cubit.dart';
import '../../cubit/top_rating_cubit/top_rate_state.dart';

class CustomRecommendedCard extends StatelessWidget {
  const CustomRecommendedCard({
    super.key,
    required this.productModel,
  });
  final ProductModel productModel;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.r12),

          ),
          child: FancyShimmerImage(
            shimmerBaseColor: AppColor.secondaryColor,
            shimmerHighlightColor: AppColor.greyColor,
            imageUrl: productModel.imagePath,
          ),
        ),
        PositionedDirectional(
          top: AppSize.h12,
          start: WidthManager.w12,
          child: Row(
            children: [
              Container(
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
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${productModel.rating}",
                      style: AppTextStyle.regular(
                        size: AppTextSize.s12,
                        height: 0,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(width: WidthManager.w4),
                    Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSize.h4,
                      ),
                      child: SvgPicture.asset(
                        AppAssetSvg.star,
                        height: AppSize.h12,
                        fit: BoxFit.fill,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(width: WidthManager.w5),
              Container(
                padding: EdgeInsets.all(
                  AppPadding.p4,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.whiteColor,
                ),
                child: InkWell(
                  onTap: () {
                    TopRateCubit.get(context).addToFavorite(productModel);
                  },
                  child: BlocConsumer<TopRateCubit, TopRateState>(
                    listener: (context, state) {
                      if (state is TopRateaddToFavoiriteFailing) {
                        AppMessage.showMessage1(
                            title: LanguageGlobalVar.error,
                            body: state.errMessage);
                      }
                    },
                    builder: (context, state) {
                      return Icon(
                        productModel.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        size: AppSize.h12,
                        color: AppColor.redColor,
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        PositionedDirectional(
          end: 0,
          bottom: AppSize.h12,
          child: Container(
            padding: EdgeInsetsDirectional.only(
              start: WidthManager.w7,
            ),
            decoration: BoxDecoration(
              color: AppColor.secondaryColor,
              borderRadius: BorderRadiusDirectional.only(
                topStart: Radius.circular(AppRadius.r10),
                bottomStart: Radius.circular(AppRadius.r10),
              ),
            ),
            child: Text(
              "\$${productModel.price}",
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
