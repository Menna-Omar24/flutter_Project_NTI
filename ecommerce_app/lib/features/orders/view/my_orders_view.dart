import 'package:ecommerce_app/core/helper/arrow_direction.dart';
import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/features/orders/view/widget/my_order_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../cubit/my_order_cubit/my_order_cubit.dart';

class MyOrdersView extends StatelessWidget {
  const MyOrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: MyOrderCubit()..getOrder(),
      child: RefreshIndicator(
        onRefresh: () async {
          MyOrderCubit().getOrder();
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
              LanguageGlobalVar.myOrders.tr,
              style: AppTextStyle.bold(
                size: AppTextSize.s28,
                color: AppColor.whiteColor,
              ),
            ),
          ),
          body: MyOrderBody(),
        ),
      ),
    );
  }
}
