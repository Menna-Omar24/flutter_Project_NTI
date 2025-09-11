import 'package:ecommerce_app/core/helper/arrow_direction.dart';
import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_circle_progress_indicator.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/features/favorites/view/widget/custom_list_of_items_fav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../cubit/my_favorite_cubit/my_favorite_cubit.dart';
import '../cubit/my_favorite_cubit/my_favorite_state.dart';

class MyFavoritesView extends StatelessWidget {
  const MyFavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyFavoriteCubit(),
      child: Builder(builder: (context) {
        return RefreshIndicator(
          onRefresh: () async {
            MyFavoriteCubit.get(context).getData();
          },
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: AppColor.primaryColor,
              toolbarHeight: DeviceWidthHeight.percentageOfHeight(
                AppSize.h129,
              ),
              leading: InkWell(
                onTap: () {
                  AppRoute.backFrom();
                },
                child: SvgPicture.asset(
                  ArrowDirection.arrowDirectionEnLeft(),
                  fit: BoxFit.scaleDown,
                ),
              ),
              centerTitle: true,
              title: Text(
                LanguageGlobalVar.myFavorites.tr,
                style: AppTextStyle.bold(
                  size: AppTextSize.s28,
                  color: AppColor.whiteColor,
                ),
              ),
            ),
            body: CustomWhiteBackground(
              child: Padding(
                padding: AppPadding.paddingHorizontalBody,
                child: BlocBuilder<MyFavoriteCubit, MyFavoriteState>(
                  builder: (context, state) {
                    if (state is MyFavoriteLaoding) {
                      return Center(
                        child: CustomCircleProgressIndicator(),
                      );
                    } else if (state is MyFavoriteError) {
                      return Center(
                        child: Text(
                          state.errMessage,
                          style: AppTextStyle.bold(
                            size: AppTextSize.s20,
                            color: AppColor.redColor,
                          ),
                        ),
                      );
                    } else if (state is MyFavoriteSuccess) {
                      return Column(
                        children: [
                          SizedBox(
                            height: AppSize.h37,
                          ),
                          CustomListOfItemsFav(
                            data: state.favorites.data,
                          ),
                        ],
                      );
                    } else {
                      return SizedBox();
                    }
                  },
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
