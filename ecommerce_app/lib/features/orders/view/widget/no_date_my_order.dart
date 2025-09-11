import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NoDataMyOrder extends StatelessWidget {
  const NoDataMyOrder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppAssetSvg.noDataInMyOrder,
          ),
          SizedBox(
            height: AppSize.h40,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: WidthManager.w12,
            ),
            child: Text(
              "You don't have any active orders at this time",
              style: AppTextStyle.medium(
                size: AppTextSize.s30,
                color: AppColor.secondaryColor,
                height: 1,
              ),
              textAlign: TextAlign.center,
            ),
          )
        ],
      ),
    );
  }
}
