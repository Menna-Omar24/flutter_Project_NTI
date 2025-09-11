import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/features/home/data/model/product_model.dart';
import 'package:ecommerce_app/features/menu/view/widget/custom_icon_add_or_remove.dart';
import 'package:ecommerce_app/features/menu/view/widget/custom_item_data_view_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../cubit/menu_item_cubit/menu_item_cubit.dart';
import '../cubit/menu_item_cubit/menu_item_state.dart';

class MenuItemView extends StatelessWidget {
  const MenuItemView({super.key, required this.product});
  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MenuItemCubit(),
      child: Builder(builder: (context) {
        return Scaffold(
          body: Column(
            children: [
              CustomItemDataViewAppBar(
                product: product,
              ),
              Expanded(
                child: CustomWhiteBackground(
                  child: Padding(
                    padding: AppPadding.paddingHorizontalBody,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: AppSize.h37),
                        Container(
                          height: DeviceWidthHeight.percentageOfHeight(
                              AppSize.h280),
                          width: double.infinity,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              AppRadius.r30,
                            ),
                          ),
                          child: Image.network(
                            product.imagePath,
                            fit: BoxFit.fill,
                          ),
                        ),
                        SizedBox(height: AppSize.h30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "\$${product.price}",
                              style: AppTextStyle.bold(
                                size: AppTextSize.s24,
                                color: AppColor.secondaryColor,
                              ),
                            ),
                            Row(
                              spacing: WidthManager.w15,
                              children: [
                                BlocBuilder<MenuItemCubit, MenuItemState>(
                                  builder: (context, state) {
                                    return CustomIconAddOrRemove(
                                      icon: Icons.remove,
                                      onTap: MenuItemCubit.get(context)
                                          .decreaseItem,
                                      isActive: MenuItemCubit.get(context)
                                          .canDecrease(),
                                    );
                                  },
                                ),
                                BlocBuilder<MenuItemCubit, MenuItemState>(
                                  builder: (context, state) {
                                    return Text(
                                      "${MenuItemCubit.get(context).count}",
                                      style: AppTextStyle.regular(
                                        size: AppTextSize.s24,
                                      ),
                                    );
                                  },
                                ),
                                CustomIconAddOrRemove(
                                  icon: Icons.add,
                                  onTap:
                                      MenuItemCubit.get(context).increaseItem,
                                  isActive: true,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSize.h16,
                          ),
                          child: Divider(
                            color: AppColor.primaryColor,
                          ),
                        ),
                        Text(
                          product.description,
                          style: AppTextStyle.regular(
                              size: AppTextSize.s18),
                        ),
                        SizedBox(
                          height: AppSize.h61,
                        ),
                        InkWell(
                          onTap: () =>
                              MenuItemCubit.get(context).addToCard(product),
                          child: Center(
                            child: Container(
                              width: DeviceWidthHeight.percentageOfWidth(
                                  WidthManager.w181),
                              decoration: BoxDecoration(
                                color: AppColor.secondaryColor,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r30,
                                ),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      AppAssetSvg.addToCard,
                                    ),
                                    SizedBox(width: WidthManager.w5),
                                    Text(
                                      LanguageGlobalVar.addToCart.tr,
                                      style: AppTextStyle.medium(
                                        size: AppTextSize.s20,
                                        color: AppColor.whiteColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
