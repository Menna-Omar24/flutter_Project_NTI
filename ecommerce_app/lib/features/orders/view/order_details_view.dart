import 'package:ecommerce_app/core/helper/arrow_direction.dart';
import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/features/orders/view/widget/order_details_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../cubit/my_order_cubit/my_order_cubit.dart';
import '../data/model/order_type_model.dart';

class OrderDetailsView extends StatelessWidget {
  const OrderDetailsView({
    super.key,
    this.isComplete = false,
    required this.order,
  });
  final bool isComplete;
  final OrderTypeModel order;
  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: MyOrderCubit(),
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
            LanguageGlobalVar.orderDetails.tr,
            style: AppTextStyle.bold(
              size: AppTextSize.s28,
              color: AppColor.whiteColor,
            ),
          ),
        ),
        body: CustomWhiteBackground(
          child: OrderDetailsBody(
            order: order,
            isComplete: isComplete,
          ),
        ),
      ),
    );
  }
}
