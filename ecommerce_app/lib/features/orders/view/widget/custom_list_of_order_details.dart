import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

import '../../data/model/item_model.dart';

class CustomListOfOrderDetails extends StatelessWidget {
  const CustomListOfOrderDetails({super.key, required this.items});
  final List<ItemModel> items;
  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      separatorBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: AppSize.h12),
          child: Divider(
            color: AppColor.yellowColor,
          ),
        );
      },
      itemBuilder: (context, index) {
        return SizedBox(
          height: DeviceWidthHeight.percentageOfHeight(AppSize.h108),
          child: Row(
            children: [
              Container(
                clipBehavior: Clip.antiAlias,
                height: DeviceWidthHeight.percentageOfHeight(AppSize.h108),
                width: DeviceWidthHeight.percentageOfWidth(WidthManager.w72),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    AppRadius.r20,
                  ),
                ),
                child: Image.network(
                  items[index].imagePath,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(
                width: WidthManager.w12,
              ),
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
                            items[index].name,
                            style: AppTextStyle.medium(
                              size: AppTextSize.s15,
                            ),
                            textAlign: TextAlign.start,
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Text(
                            items[index].description,
                            style: AppTextStyle.medium(
                              size: AppTextSize.s13,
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
                          "\$${items[index].price}",
                          style: AppTextStyle.light(
                            size: AppTextSize.s14,
                          ),
                        ),
                        Center(
                          child: Row(
                            spacing: WidthManager.w7,
                            children: [
                              Icon(
                                Icons.remove,
                                color: AppColor.secondaryColor,
                                size: AppSize.h10,
                              ),
                              Text(
                                "${items[index].quantity}",
                                style: AppTextStyle.regular(
                                  size: AppTextSize.s13,
                                ),
                              ),
                              Icon(
                                Icons.add,
                                color: AppColor.secondaryColor,
                                size: AppSize.h10,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
      itemCount: items.length,
    );
  }
}
