import 'package:dotted_line/dotted_line.dart';
import 'package:ecommerce_app/core/constant/constant.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class CustomListOfCost extends StatelessWidget {
  const CustomListOfCost({
    super.key,
    required this.price,
  });
  final List<double> price;
  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: listOfCost.length + 1,
      itemBuilder: (context, index) {
        if (index == listOfCost.length - 1) {
          return DottedLine(
            dashColor: AppColor.yellowColor,
          );
        } else if (index == listOfCost.length) {
          index--;
        }
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              listOfCost[index],
              style: AppTextStyle.medium(
                size: AppTextSize.s20,
              ),
            ),
            Text(
              "\$${price[index]}",
              style: AppTextStyle.medium(
                size: AppTextSize.s20,
              ),
            ),
          ],
        );
      },
      separatorBuilder: (context, index) {
        return SizedBox(
          height: AppSize.h19,
        );
      },
    );
  }
}
