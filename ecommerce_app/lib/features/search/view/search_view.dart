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
import 'package:ecommerce_app/core/widget/custom_list_of_items.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/features/search/view/widget/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../cubit/search_cubit/search_cubit.dart';
import '../cubit/search_cubit/search_state.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchCubit(),
      child: Builder(builder: (context) {
        return Scaffold(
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
            title: CustomTextField(
              onChanged: SearchCubit.get(context).onChangeText,
            ),
          ),
          body: CustomWhiteBackground(
            child: Padding(
              padding: AppPadding.paddingHorizontalBody,
              child: BlocBuilder<SearchCubit, SearchState>(
                builder: (context, state) {
                  if (state is SearchLaoding) {
                    return Center(
                      child: CustomCircleProgressIndicator(),
                    );
                  } else if (state is SearchFailing) {
                    return Center(
                      child: Text(
                        state.errMessage,
                        style: AppTextStyle.regular(
                            size: AppTextSize.s18,
                            color: AppColor.redColor),
                      ),
                    );
                  } else if (state is SearchSuccess) {
                    return Column(
                      children: [
                        SizedBox(
                          height: AppSize.h37,
                        ),

                        // path data to it
                        CustomListOfItems(
                          data: state.data,
                        ),
                      ],
                    );
                  } else {
                    return Center(
                      child: Text(
                        LanguageGlobalVar.searchAbout.tr,
                        style: AppTextStyle.regular(
                          size: AppTextSize.s20,
                        ),
                      ),
                    );
                  }
                },
              ),
            ),
          ),
        );
      }),
    );
  }
}
