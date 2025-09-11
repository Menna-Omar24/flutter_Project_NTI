import 'package:ecommerce_app/core/helper/formate_date.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:flutter/material.dart';

import '../../data/model/order_type_model.dart';
import '../order_details_view.dart';
import 'custom_of_complete_or_cancel_order.dart';

class ListOfCompleteTask extends StatelessWidget {
  const ListOfCompleteTask({super.key, required this.orderType});
  final List<OrderTypeModel> orderType;
  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemBuilder: (context, index) {
        return CustomOfCompleteOrCancelTask(
          isComplete: true,
          item: orderType[index].items![0],
          date: formatDate(orderType[index].orderDate!),
          onTap: () {
            AppRoute.navigateTo(
              OrderDetailsView(
                isComplete: true,
                order: orderType[index],
              ),
            );
          },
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
