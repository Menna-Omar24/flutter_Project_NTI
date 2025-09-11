import 'package:ecommerce_app/core/helper/arrow_direction.dart';
import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_list_of_items.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/features/home/data/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class BestSellerView extends StatelessWidget {
  const BestSellerView({super.key, required this.data});
  final List<ProductModel> data;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryColor,
        toolbarHeight: DeviceWidthHeight.percentageOfHeight(
          AppSize.h129,
        ),
        leading: InkWell(
          onTap: () {
            AppRoute.backFrom();
          },
          child: SvgPicture.asset(
            ArrowDirection.arrowDirectionEnLeft(),
            fit: BoxFit.scaleDown,
          ),
        ),
        centerTitle: true,
        title: Text(
          LanguageGlobalVar.bestSeller.tr,
          style: AppTextStyle.bold(
            size: AppTextSize.s28,
            color: AppColor.whiteColor,
          ),
        ),
      ),
      body: CustomWhiteBackground(
        child: Padding(
          padding: AppPadding.paddingHorizontalBody,
          child: Column(
            children: [
              SizedBox(
                height: AppSize.h37,
              ),
              CustomListOfItems(
                data: data,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
