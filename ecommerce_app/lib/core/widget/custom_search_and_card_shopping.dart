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
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../features/cart/view/cart_view.dart';
import '../../features/search/view/search_view.dart';

class CustomSearchAndCardShopping extends StatelessWidget {
  const CustomSearchAndCardShopping({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: AppSize.h34,
        width: DeviceWidthHeight.width,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: DeviceWidthHeight.percentageOfWidth(WidthManager.w282),
              child: InkWell(
                onTap: () {
                  AppRoute.navigateTo(SearchView());
                },
                child: TextField(
                  enabled: false,
                  style: AppTextStyle.light(
                    size: AppTextSize.s18,
                    color: AppColor.grey1Color,
                  ),
                  cursorHeight: AppSize.h15,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColor.whiteColor,
                    hintText: LanguageGlobalVar.search.tr,
                    hintStyle: AppTextStyle.light(
                      size: AppTextSize.s18,
                      color: AppColor.grey1Color,
                      height: 1,
                    ),
                    enabledBorder: outlineInputBorder(),
                    focusedBorder:
                        outlineInputBorder(color: AppColor.blueColor),
                    errorBorder:
                        outlineInputBorder(color: AppColor.redColor),
                    focusedErrorBorder:
                        outlineInputBorder(color: AppColor.blueColor),
                    disabledBorder: outlineInputBorder(),
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                AppRoute.navigateTo(CartView());
              },
              child: Container(
                padding: EdgeInsets.all(AppPadding.p5),
                decoration: BoxDecoration(
                  color: AppColor.whiteColor,
                  borderRadius: BorderRadius.circular(
                    AppRadius.r10,
                  ),
                ),
                child: SvgPicture.asset(
                  AppAssetSvg.shoppingIcon,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  OutlineInputBorder outlineInputBorder(
      {Color color = AppColor.whiteColor}) {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: color,
      ),
      borderRadius: BorderRadius.circular(
        AppRadius.r30,
      ),
    );
  }
}
