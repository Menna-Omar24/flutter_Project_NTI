import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_search_and_card_shopping.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/core/widget/custom_list_of_items.dart';
import 'package:ecommerce_app/features/menu/view/widget/custom_category_section.dart';
import 'package:ecommerce_app/features/menu/view/widget/menu_view_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/menu_cubit/menu_cubit.dart';
import '../cubit/menu_cubit/menu_state.dart';

class MenuView extends StatelessWidget {
  const MenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        MenuCubit.get(context).getData();
      },
      child: Column(
        children: [
          SizedBox(
            height: DeviceWidthHeight.percentageOfHeight(AppSize.h116),
            child: Padding(
              padding: AppPadding.paddingHorizontalBody,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomSearchAndCardShopping(),
                ],
              ),
            ),
          ),
          Expanded(
            child: CustomWhiteBackground(
              child: Padding(
                padding: AppPadding.paddingHorizontalBody,
                child: BlocBuilder<MenuCubit, MenuState>(
                  builder: (context, state) {
                    if (state is MenuGetDataLoading) {
                      return MenuViewLoading();
                    } else if (state is MenuGetDataFailing) {
                      return Center(
                        child: Text(
                          state.errMessage,
                          style: AppTextStyle.semiBold(
                              size: AppTextSize.s18,
                              color: AppColor.redColor),
                        ),
                      );
                    }
                    return Column(
                      children: [
                        SizedBox(
                          height: AppSize.h26,
                        ),
                        CustomCategorySection(),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSize.h12,
                          ),
                          child: Divider(
                            color: AppColor.primaryColor,
                          ),
                        ),
                        CustomListOfItems(
                          data: MenuCubit.get(context).curentList(),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
