import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

import '../../cubit/top_rating_cubit/top_rate_cubit.dart';
import '../../cubit/top_rating_cubit/top_rate_state.dart';
import 'custom_recommended_card.dart';

class RecommendedSections extends StatelessWidget {
  const RecommendedSections({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TopRateCubit, TopRateState>(
      builder: (context, state) {
        if (state is TopRateFailing) {
          return Padding(
            padding: AppPadding.paddingHorizontalBody,
            child: SliverToBoxAdapter(
              child: Center(
                child: Text(
                  state.errMessage,
                  style: AppTextStyle.medium(
                    size: AppTextSize.s20,
                  ),
                ),
              ),
            ),
          );
        } else if (state is TopRateLoading) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: AppPadding.paddingHorizontalBody,
              child: Shimmer.fromColors(
                baseColor: AppColor.greyColor,
                highlightColor: AppColor.secondaryColor,
                child: GridView.builder(
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: WidthManager.w159 / AppSize.h140,
                    mainAxisSpacing: AppSize.h10,
                    crossAxisSpacing: WidthManager.w7,
                  ),
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          AppRadius.r12,
                        ),
                        color: AppColor.greyColor,
                      ),
                    );
                  },
                  itemCount: 2,
                ),
              ),
            ),
          );
        }
        return SliverPadding(
          padding: AppPadding.paddingHorizontalBody,
          sliver: SliverGrid.builder(
            itemCount: TopRateCubit.get(context).data.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: WidthManager.w159 / AppSize.h140,
              mainAxisSpacing: AppSize.h10,
              crossAxisSpacing: WidthManager.w7,
            ),
            itemBuilder: (context, index) {
              return CustomRecommendedCard(
                productModel: TopRateCubit.get(context).data[index],
              );
            },
          ),
        );
      },
    );
  }
}
