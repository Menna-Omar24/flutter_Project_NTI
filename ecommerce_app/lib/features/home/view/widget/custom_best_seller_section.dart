import 'package:ecommerce_app/core/helper/arrow_direction.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../cubit/best_seller_cubit/best_seller_cubit.dart';
import '../../cubit/best_seller_cubit/best_seller_state.dart';
import '../best_seller_view.dart';
import 'best_seller_section_loading.dart';
import 'custom_card_of_best_seller.dart';

class CustomBestSellerSection extends StatelessWidget {
  const CustomBestSellerSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BestSellerCubit, BestSellerState>(
      builder: (context, state) {
        if (state is BestSellerLoading) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LanguageGlobalVar.bestSeller.tr,
                style: AppTextStyle.medium(
                  size: AppTextSize.s20,
                ),
              ),
              BestSellerSectionLoading(),
            ],
          );
        } else if (state is BestSellerFailing) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LanguageGlobalVar.bestSeller.tr,
                style: AppTextStyle.medium(
                  size: AppTextSize.s20,
                ),
              ),
              Center(
                child: Text(
                  state.errMessage,
                  style: AppTextStyle.medium(
                      size: AppTextSize.s17, color: AppColor.redColor),
                ),
              ),
            ],
          );
        } else if (state is BestSellerSuccess) {
          return Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LanguageGlobalVar.bestSeller.tr,
                    style: AppTextStyle.medium(
                      size: AppTextSize.s24,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      AppRoute.navigateTo(BestSellerView(
                        data: state.data,
                      ));
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Center(
                          child: Text(
                            LanguageGlobalVar.viewAll.tr,
                            style: AppTextStyle.semiBold(
                              size: AppTextSize.s16,
                              color: AppColor.secondaryColor,
                              height: 0,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: WidthManager.w7,
                        ),
                        SvgPicture.asset(
                          ArrowDirection.arrowDirectionEnRight(),
                          width: WidthManager.w12,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSize.h10),
              ListOfBestSeller(
                data: state.data,
              ),
            ],
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
