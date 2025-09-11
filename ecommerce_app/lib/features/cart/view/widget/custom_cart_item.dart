import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/model/my_card_model.dart';
import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../cubit/card_cubit/card_cubit.dart';

class CustomCardItem extends StatelessWidget {
  const CustomCardItem({
    super.key,
    required this.card,
  });
  final MyCardModel card;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: DeviceWidthHeight.percentageOfHeight(
        AppSize.h80,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                clipBehavior: Clip.antiAlias,
                height: DeviceWidthHeight.percentageOfHeight(
                  AppSize.h80,
                ),
                width: DeviceWidthHeight.percentageOfWidth(
                  WidthManager.w98,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    AppRadius.r20,
                  ),
                ),
                child: Image.network(
                  card.product.imagePath,
                  fit: BoxFit.fill,
                ),
              ),
              SizedBox(width: WidthManager.w12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    card.product.name,
                    style: AppTextStyle.medium(
                      size: AppTextSize.s20,
                    ),
                  ),
                  SizedBox(
                    height: AppSize.h5,
                  ),
                  Text(
                    "\$${card.product.price}",
                    style: AppTextStyle.light(
                      size: AppTextSize.s14,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () => CardCubit.get(context).delete(card),
                child: SvgPicture.asset(
                  AppAssetSvg.deleteicon,
                  width: 24,
                ),
              ),
              Row(
                spacing: WidthManager.w7,
                children: [
                  ButtonAddOrRemove(
                    icon: Icons.remove,
                    onTap: () {
                      CardCubit.get(context).decrease(card);
                    },
                  ),
                  Text(
                    card.count.toString(),
                    style: AppTextStyle.regular(
                      size: AppTextSize.s18,
                    ),
                  ),
                  ButtonAddOrRemove(
                    icon: Icons.add,
                    onTap: () {
                      CardCubit.get(context).increase(card);
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ButtonAddOrRemove extends StatelessWidget {
  const ButtonAddOrRemove({
    super.key,
    this.onTap,
    required this.icon,
  });
  final void Function()? onTap;
  final IconData? icon;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: WidthManager.w18,
        height: AppSize.h18,
        decoration: BoxDecoration(
          color: AppColor.secondaryColor,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: AppColor.whiteColor,
          size: AppSize.h12,
        ),
      ),
    );
  }
}
