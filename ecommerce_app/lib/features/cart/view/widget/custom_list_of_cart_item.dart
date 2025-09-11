import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/card_cubit/card_cubit.dart';
import '../../cubit/card_cubit/card_state.dart';
import 'custom_cart_item.dart';

class CustomListOfCartItem extends StatelessWidget {
  const CustomListOfCartItem({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CardCubit, CardState>(
      builder: (context, state) {
        return SliverList.separated(
          itemBuilder: (context, index) {
            return CustomCardItem(
              card: CardCubit.get(context).getData()[index],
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
          itemCount: CardCubit.get(context).getData().length,
        );
      },
    );
  }
}
