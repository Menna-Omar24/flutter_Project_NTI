import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/helper/formate_date.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/helper/app_message.dart';
import '../../../../core/localization/language_globale_var.dart';
import '../../cubit/my_order_cubit/my_order_cubit.dart';
import '../../data/model/item_model.dart';
import '../../data/model/order_type_model.dart';
import '../driver_tracker_view.dart';
import '../order_details_view.dart';
import 'custom_button_of_order.dart';

class ListOfActiveOrder extends StatelessWidget {
  const ListOfActiveOrder({super.key, required this.orderType});

  final List<OrderTypeModel> orderType;

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemBuilder: (context, index) {
        return CustomCardOfActiveOrder(
          order: orderType[index],
          onTap: () {
            AppRoute.navigateTo(OrderDetailsView(
              order: orderType[index],
            ));
          },
          date: formatDate(orderType[index].orderDate!),
          item: orderType[index].items![0],
        );
      },
      separatorBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSize.h17),
          child: Divider(
            color: AppColor.yellowColor,
          ),
        );
      },
      itemCount: orderType.length,
    );
  }
}

class CustomCardOfActiveOrder extends StatelessWidget {
  const CustomCardOfActiveOrder({
    super.key,
    this.onTap,
    required this.item,
    required this.date,
    required this.order,
  });

  final void Function()? onTap;
  final ItemModel item;
  final String date;
  final OrderTypeModel order;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: DeviceWidthHeight.percentageOfHeight(AppSize.h108),
      child: Row(
        children: [
          InkWell(
            onTap: onTap,
            child: Container(
              clipBehavior: Clip.antiAlias,
              height: DeviceWidthHeight.percentageOfHeight(AppSize.h108),
              width: DeviceWidthHeight.percentageOfWidth(WidthManager.w72),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.r20),
              ),
              child: FancyShimmerImage(
                shimmerBaseColor: AppColor.greyColor,
                shimmerHighlightColor: AppColor.secondaryColor,
                boxFit: BoxFit.fill,
                imageUrl: item.imagePath,
              ),
            ),
          ),
          SizedBox(width: WidthManager.w12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        item.name,
                        style: AppTextStyle.medium(
                          size: AppTextSize.s20,
                        ),
                        textAlign: TextAlign.start,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        "\$${item.price}",
                        style: AppTextStyle.medium(
                          size: AppTextSize.s20,
                          color: AppColor.secondaryColor,
                        ),
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      date,
                      style: AppTextStyle.light(size: AppTextSize.s14),
                    ),
                    Text(
                      "${item.quantity} items",
                      style: AppTextStyle.light(size: AppTextSize.s14),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomButtonOfOrder(
                      title: "Cancel Order",
                      isActive: true,
                      textSize: AppTextSize.s15,
                      onTap: () =>
                          MyOrderCubit.get(context).cancelOrder(order.id!),
                    ),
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
