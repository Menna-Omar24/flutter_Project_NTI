import 'package:ecommerce_app/core/model/my_card_model.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:flutter/material.dart';

import 'custom_card_of_confirm_order.dart';

class CustomListOfConfirmItem extends StatelessWidget {
  const CustomListOfConfirmItem({super.key, required this.data});
  final List<MyCardModel> data;
  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemBuilder: (context, index) {
        return CustomCartOfConfirmOrder(
          card: data[index],
        );
      },
      separatorBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: AppSize.h12),
          child: Divider(
            color: AppColor.yellowColor,
          ),
        );
      },
      itemCount: data.length,
    );
  }
}
