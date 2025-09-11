import 'package:ecommerce_app/core/helper/app_message.dart';
import 'package:ecommerce_app/core/helper/arrow_direction.dart';
import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_circle_progress_indicator.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/core/widget/default_button.dart';
import 'package:ecommerce_app/features/cart/view/widget/custom_list_of_confirm_item.dart';
import 'package:ecommerce_app/features/cart/view/widget/custom_list_of_cost.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../home/view/home_view.dart';
import '../../map/views/map_view.dart';
import '../cubit/card_cubit/card_cubit.dart';
import '../cubit/confirm_order_cubit/confirm_order_cubit.dart';
import '../cubit/confirm_order_cubit/confirm_order_state.dart';

class MyConfirmOrdersView extends StatelessWidget {
  MyConfirmOrdersView({super.key});

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CardCubit(),
      child: Builder(builder: (context) {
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
              LanguageGlobalVar.confirmOrder.tr,
              style: AppTextStyle.bold(
                size: AppTextSize.s28,
                color: AppColor.whiteColor,
              ),
            ),
          ),
          body: CustomWhiteBackground(
            child: Padding(
              padding: AppPadding.paddingHorizontalBody,
              child: Form(
                key: _formKey,
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: AppSize.h50),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Shipping Address",
                                style: AppTextStyle.bold(
                                  size: AppTextSize.s24,
                                ),
                              ),
                              TextButton(
                                onPressed: () async {
                                  final result = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const MapView(),
                                    ),
                                  );
                                  if (result != null) {
                                    _addressController.text =
                                    "${result.latitude}, ${result.longitude}";
                                  }
                                },
                                child: Text(
                                  "Open Maps",
                                  style: AppTextStyle.medium(
                                    size: AppTextSize.s15,
                                    color: AppColor.secondaryColor,
                                  ),
                                ),
                              )
                            ],
                          ),
                          SizedBox(height: AppSize.h20),
                          Container(
                            padding: EdgeInsets.symmetric(
                              vertical: AppSize.h11,
                              horizontal: WidthManager.w15,
                            ),
                            decoration: BoxDecoration(
                              color: AppColor.yellowColor,
                              borderRadius: BorderRadius.circular(
                                AppRadius.r20,
                              ),
                            ),
                            child: TextFormField(
                              controller: _addressController,
                              decoration: InputDecoration(
                                hintText: "778 Locust View Drive Oaklanda, CA",
                                hintStyle: AppTextStyle.regular(
                                  size: AppTextSize.s16,
                                  height: 1,
                                ),
                                border: InputBorder.none,
                              ),
                              style: AppTextStyle.regular(
                                size: AppTextSize.s16,
                                height: 1,
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Please enter your address";
                                }
                                return null;
                              },
                            ),
                          ),
                          SizedBox(height: AppSize.h50),
                          Text(
                            "Order Summary",
                            style: AppTextStyle.medium(
                              size: AppTextSize.s20,
                            ),
                          ),
                          SizedBox(height: AppSize.h10),
                          Divider(color: AppColor.yellowColor),
                          SizedBox(height: AppSize.h10),
                        ],
                      ),
                    ),
                    CustomListOfConfirmItem(
                      data: CardCubit.get(context).getData(),
                    ),
                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: AppSize.h12),
                            child: Divider(
                              color: AppColor.yellowColor,
                            ),
                          ),
                          SizedBox(height: AppSize.h27),
                        ],
                      ),
                    ),
                    CustomListOfCost(
                      price: [
                        CardCubit.get(context).price(),
                        0,
                        0,
                        CardCubit.get(context).price()
                      ],
                    ),
                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          SizedBox(height: AppSize.h40),
                          BlocProvider(
                            create: (context) => ConfirmOrderCubit(),
                            child: BlocConsumer<ConfirmOrderCubit,
                                ConfirmOrderState>(
                              listener: (context, state) {
                                if (state is ConfirmOrderFailing) {
                                  AppMessage.showMessage1(
                                      title: LanguageGlobalVar.error,
                                      body: state.errMessage);
                                } else if (state is ConfirmOrderSuccess) {
                                  AppRoute.navigateToAndNoOptionToBack(
                                    HomeView(),
                                  );
                                }
                              },
                              builder: (context, state) {
                                if (state is ConfirmOrderLaoding) {
                                  return const Center(
                                    child: CustomCircleProgressIndicator(),
                                  );
                                }
                                return DefaultButton(
                                  text: "Place Order",
                                  backgroundColor: AppColor.primaryColor,
                                  textColor: AppColor.secondaryColor,
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      ConfirmOrderCubit.get(context).placeOrder();
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                          SizedBox(height: AppSize.h80),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
