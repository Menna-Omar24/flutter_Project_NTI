import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/menu_cubit/menu_cubit.dart';
import '../../cubit/menu_cubit/menu_state.dart';
import 'custom_card_category.dart';

class CustomCategorySection extends StatelessWidget {
  const CustomCategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: DeviceWidthHeight.percentageOfHeight(AppSize.h90),
      child: BlocBuilder<MenuCubit, MenuState>(
        builder: (context, state) {
          return ListView.separated(
            itemCount: MenuCubit.get(context).data.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return BlocBuilder<MenuCubit, MenuState>(
                builder: (context, state) {
                  return InkWell(
                    onTap: () => MenuCubit.get(context).selectCategory(index),
                    child: CustomCardCategory(
                      isActive: MenuCubit.get(context).isSelect(index),
                      categoryModel: MenuCubit.get(context).data[index],
                    ),
                  );
                },
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(width: WidthManager.w18);
            },
          );
        },
      ),
    );
  }
}
