import 'package:ecommerce_app/core/helper/app_message.dart';
import 'package:ecommerce_app/core/helper/arrow_direction.dart';
import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/features/home/data/model/product_model.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../cubit/menu_item_cubit/menu_item_cubit.dart';
import '../../cubit/menu_item_cubit/menu_item_state.dart';

class CustomItemDataViewAppBar extends StatelessWidget {
  const CustomItemDataViewAppBar({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: DeviceWidthHeight.percentageOfHeight(AppSize.h129),
      child: SafeArea(
        child: Padding(
          padding: AppPadding.paddingHorizontalBody,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: WidthManager.w20,
                children: [
                  InkWell(
                    onTap: () {
                      AppRoute.backFrom();
                    },
                    child: SizedBox(
                      height: AppSize.h30,
                      width: AppSize.h30,
                      child: SvgPicture.asset(
                        ArrowDirection.arrowDirectionEnLeft(),
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: AppSize.h17),
                      Row(
                        spacing: WidthManager.w12,
                        children: [
                          Text(
                            product.name,
                            style: AppTextStyle.medium(
                              size: AppTextSize.s20,
                            ),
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
                        ],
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
                                size: AppTextSize.s16,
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
                                height: AppSize.h8,
                                fit: BoxFit.fill,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              InkWell(
                onTap: () =>
                    MenuItemCubit.get(context).addToFavOrRemove(product),
                child: Container(
                  padding: EdgeInsets.all(AppSize.h4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColor.redColor,
                  ),
                  child: BlocConsumer<MenuItemCubit, MenuItemState>(
                    listener: (context, state) {
                      if (state is MenuItemAddToFavError) {
                        AppMessage.showMessage1(
                            title: LanguageGlobalVar.error,
                            body: state.errMessage);
                      }
                    },
                    builder: (context, state) {
                      return Icon(
                        MenuItemCubit.get(context).iconOfFavorite(product),
                        size: AppSize.h16,
                        color: AppColor.whiteColor,
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
