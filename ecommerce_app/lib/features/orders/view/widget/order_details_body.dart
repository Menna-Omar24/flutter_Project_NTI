import 'dart:async';

import 'package:ecommerce_app/core/helper/app_message.dart';
import 'package:ecommerce_app/core/helper/formate_date.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_circle_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../cart/view/widget/custom_list_of_cost.dart';
import '../../cubit/my_order_cubit/my_order_cubit.dart';
import '../../cubit/my_order_cubit/my_order_state.dart';
import '../../data/model/order_type_model.dart';
import '../driver_tracker_view.dart';
import 'custom_button_of_order.dart';
import 'custom_list_of_order_details.dart';


class OrderDetailsBody extends StatelessWidget {
  const OrderDetailsBody({
    super.key,
    required this.isComplete,
    required this.order,
  });

  final bool isComplete;
  final OrderTypeModel order;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.paddingHorizontalBody,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: AppSize.h30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Order No. ${order.id}",
                      style: AppTextStyle.medium(
                        size: AppTextSize.s20,
                      ),
                    ),
                    Text(
                      isComplete ? "Completed" : "Active",
                      style: AppTextStyle.medium(
                        size: AppTextSize.s20,
                        color: isComplete
                            ? AppColor.green
                            : AppColor.secondaryColor,
                      ),
                    ),
                  ],
                ),
                Text(
                  formatDate(order.orderDate!),
                  style: AppTextStyle.light(
                    size: AppTextSize.s14,
                  ),
                ),
                SizedBox(height: AppSize.h15),
                if (isComplete)
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColor.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppRadius.r12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, color: AppColor.green),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "Order Delivered on ${formatDate(order.orderChangeDate ?? order.orderDate!)}",
                            style: AppTextStyle.bold(
                              size: AppTextSize.s16,
                              color: AppColor.green,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                SizedBox(height: AppSize.h15),
                Divider(color: AppColor.yellowColor),
                SizedBox(height: AppSize.h15),
              ],
            ),
          ),

          CustomListOfOrderDetails(items: order.items!),

          SliverToBoxAdapter(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: AppSize.h12),
                  child: Divider(color: AppColor.yellowColor),
                ),
                SizedBox(height: AppSize.h27),
              ],
            ),
          ),

          CustomListOfCost(
            price: [
              order.subtotal!,
              order.tax!,
              order.shipping!,
              order.total!,
            ],
          ),

          isComplete
              ? SliverToBoxAdapter()
              : SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(height: AppSize.h40),
                BlocConsumer<MyOrderCubit, MyOrderState>(
                  listener: (context, state) {
                    if (state is MyOrderCancelOrderSuccess) {
                      AppMessage.showMessage2(
                        title: LanguageGlobalVar.success.tr,
                        body: "Cancel Order Success",
                      );
                      Timer(const Duration(seconds: 4), () {
                        AppRoute.backFrom();
                      });
                    } else if (state is MyOrderCancelOrderFailing) {
                      AppMessage.showMessage1(
                        title: LanguageGlobalVar.error.tr,
                        body: state.errMessage,
                      );
                    }
                  },
                  builder: (context, state) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        state is MyOrderCancelOrderLoading
                            ? CustomCircleProgressIndicator()
                            : CustomButtonOfOrder(
                          title: "Cancel Order",
                          isActive: true,
                          textSize: AppTextSize.s15,
                          onTap: state is MyOrderCancelOrderSuccess
                              ? () {}
                              : () => MyOrderCubit.get(context)
                              .cancelOrder(order.id!),
                        ),
                        SizedBox(width: 8),
                        CustomButtonOfOrder(
                          title: "Track Driver",
                          isActive: false,
                          textSize: AppTextSize.s15,
                          onTap: () {
                            if (order.driver != null &&
                                order.driver!.latitude != null &&
                                order.driver!.longitude != null) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DriverTrackerView(
                                    driverLat: order.driver!.latitude!,
                                    driverLng: order.driver!.longitude!,
                                  ),
                                ),
                              );
                            } else {
                              AppMessage.showMessage1(
                                title: LanguageGlobalVar.error.tr,
                                body: "No driver assigned for this order yet",
                              );
                            }
                          },
                        ),
                      ],
                    );
                  },
                ),
                SizedBox(height: AppSize.h80),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
