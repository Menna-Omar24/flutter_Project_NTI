import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/widget/custom_card_of_item.dart';
import 'package:ecommerce_app/features/home/data/model/product_model.dart';
import 'package:ecommerce_app/features/menu/view/menu_item_view.dart';
import 'package:flutter/material.dart';

class CustomListOfItems extends StatelessWidget {
  const CustomListOfItems({
    super.key,
    required this.data,
  });
  final List<ProductModel> data;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSize.h20),
        child: ListView.separated(
          padding: EdgeInsets.all(0),
          itemBuilder: (context, index) {
            return InkWell(
                onTap: () {
                  AppRoute.navigateTo(MenuItemView(
                    product: data[index],
                  ));
                },
                child: CustomCardOfItem(
                  product: data[index],
                ));
          },
          separatorBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AppSize.h26,
              ),
              child: Divider(
                color: AppColor.primaryColor,
              ),
            );
          },
          itemCount: data.length,
        ),
      ),
    );
  }
}
