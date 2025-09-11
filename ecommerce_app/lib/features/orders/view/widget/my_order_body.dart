import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_circle_progress_indicator.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/features/orders/view/widget/top_section_my_order_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/my_order_cubit/my_order_cubit.dart';
import '../../cubit/my_order_cubit/my_order_state.dart';
import 'no_date_my_order.dart';

class MyOrderBody extends StatelessWidget {
  const MyOrderBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomWhiteBackground(
      child: Padding(
        padding: AppPadding.paddingHorizontalBody,
        child: BlocConsumer<MyOrderCubit, MyOrderState>(
          listener: (context, state) {},
          builder: (context, state) {
            if (state is MyOrderGetDataLoading) {
              return CustomScrollView(
                slivers: [
                  TopSectionMyOrderBody(),
                  SliverFillRemaining(
                    child: Center(
                      child: CustomCircleProgressIndicator(),
                    ),
                  ),
                ],
              );
            } else if (state is MyOrderGetDataFailing) {
              return CustomScrollView(
                slivers: [
                  TopSectionMyOrderBody(),
                  SliverFillRemaining(
                    child: Center(
                      child: Text(
                        state.errMessage,
                        style: AppTextStyle.bold(
                          size: AppTextSize.s20,
                          color: AppColor.redColor,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }
            return CustomScrollView(
              slivers: [
                TopSectionMyOrderBody(),
                MyOrderCubit.get(context).orderType.isEmpty
                    ? NoDataMyOrder()
                    : SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: AppSize.h19, bottom: AppSize.h11),
                          child: Divider(
                            color: AppColor.yellowColor,
                          ),
                        ),
                      ),
                MyOrderCubit.get(context).orderType.isNotEmpty
                    ? MyOrderCubit.get(context).currentList()
                    : SliverToBoxAdapter(),
                MyOrderCubit.get(context).orderType.isNotEmpty
                    ? SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: AppSize.h15, bottom: AppSize.h20),
                          child: Divider(
                            color: AppColor.yellowColor,
                          ),
                        ),
                      )
                    : SliverToBoxAdapter(),
              ],
            );
          },
        ),
      ),
    );
  }
}
