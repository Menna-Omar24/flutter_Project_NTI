import 'package:ecommerce_app/core/helper/arrow_direction.dart';
import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/core/widget/default_button.dart';
import 'package:ecommerce_app/features/cart/view/widget/custom_list_of_cart_item.dart';
import 'package:ecommerce_app/features/cart/view/widget/custom_list_of_cost.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../cubit/card_cubit/card_cubit.dart';
import '../cubit/card_cubit/card_state.dart';
import 'confirm_order_view.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CardCubit(),
      child: Scaffold(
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
            LanguageGlobalVar.cart.tr,
            style: AppTextStyle.bold(
              size: AppTextSize.s28,
              color: AppColor.whiteColor,
            ),
          ),
        ),
        body: CustomWhiteBackground(
          child: Padding(
            padding: AppPadding.paddingHorizontalBody,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: AppSize.h50,
                      ),
                      BlocBuilder<CardCubit, CardState>(
                        builder: (context, state) {
                          return Text(
                            "You have ${CardCubit.get(context).mycard.data.length}  items in the cart",
                            style: AppTextStyle.regular(
                              size: AppTextSize.s20,
                            ),
                          );
                        },
                      ),
                      SizedBox(
                        height: AppSize.h20,
                      ),
                    ],
                  ),
                ),
                CustomListOfCartItem(),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: AppSize.h12),
                        child: Divider(
                          color: AppColor.yellowColor,
                        ),
                      ),
                      SizedBox(
                        height: AppSize.h50,
                      ),
                    ],
                  ),
                ),
                BlocBuilder<CardCubit, CardState>(
                  builder: (context, state) {
                    return CustomListOfCost(
                      price: [
                        CardCubit.get(context).price(),
                        0,
                        0,
                        CardCubit.get(context).price()
                      ],
                    );
                  },
                ),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      SizedBox(
                        height: AppSize.h80,
                      ),
                      DefaultButton(
                        text: "Checkout",
                        backgroundColor: AppColor.primaryColor,
                        textColor: AppColor.secondaryColor,
                        onPressed: () {
                          AppRoute.navigateTo(
                            MyConfirmOrdersView(),
                          );
                        },
                      ),
                      SizedBox(
                        height: AppSize.h80,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
