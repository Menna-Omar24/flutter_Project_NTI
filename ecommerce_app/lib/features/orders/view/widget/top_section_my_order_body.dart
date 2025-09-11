import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:flutter/material.dart';

import '../../cubit/my_order_cubit/my_order_cubit.dart';
import 'custom_button_of_order.dart';

class TopSectionMyOrderBody extends StatelessWidget {
  const TopSectionMyOrderBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          SizedBox(height: AppSize.h27),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              3,
              (index) => CustomButtonOfOrder(
                onTap: () =>
                    MyOrderCubit.get(context).changeCurrentIndex(index),
                title: MyOrderCubit.get(context).getMyOrderTypeTitil()[index],
                isActive: index == MyOrderCubit.get(context).currentIndex,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
