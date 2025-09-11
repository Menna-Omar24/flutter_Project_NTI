import 'package:ecommerce_app/core/helper/formate_date.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:flutter/material.dart';

import '../../data/model/order_type_model.dart';
import 'custom_of_complete_or_cancel_order.dart';

class ListOfCancelOrder extends StatelessWidget {
  const ListOfCancelOrder({super.key, required this.orderType});
  final List<OrderTypeModel> orderType;
  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemBuilder: (context, index) {
        return CustomOfCompleteOrCancelTask(
          item: orderType[index].items![0],
          date: formatDate(orderType[index].orderDate!),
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
