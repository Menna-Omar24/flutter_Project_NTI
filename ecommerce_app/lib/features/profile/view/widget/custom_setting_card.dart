import 'package:ecommerce_app/core/helper/arrow_direction.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/features/profile/data/model/setting_card_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomSettingCard extends StatelessWidget {
  const CustomSettingCard({
    super.key,
    required this.model,
    this.isEnd = true,
    this.onTap,
  });
  final SettingCardModel model;
  final bool isEnd;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ListTile(
        leading: SvgPicture.asset(
          model.icon,
          colorFilter:
              ColorFilter.mode(AppColor.secondaryColor, BlendMode.srcIn),
          width: WidthManager.w24,
          height: AppSize.h26,
        ),
        title: Text(
          model.title,
          style: AppTextStyle.medium(
            size: AppTextSize.s24,
          ),
        ),
        trailing: isEnd
            ? SvgPicture.asset(
                ArrowDirection.arrowDirectionEnRight(),
                fit: BoxFit.scaleDown,
              )
            : null,
      ),
    );
  }
}
