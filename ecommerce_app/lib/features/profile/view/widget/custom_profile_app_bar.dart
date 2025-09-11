import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/utils/app_text_size.dart';
import 'package:ecommerce_app/core/utils/app_text_style.dart';
import 'package:ecommerce_app/features/profile/data/repo/profile_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/cubit/update_profile_cubit/update_profile_cubit.dart';
import '../../../../core/cubit/update_profile_cubit/update_profile_state.dart';

class CustomProfileAppBar extends StatelessWidget {
  const CustomProfileAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: UpdateProfileCubit(),
      child: SizedBox(
        height: DeviceWidthHeight.percentageOfHeight(
          AppSize.h129,
        ),
        child: BlocBuilder<UpdateProfileCubit, UpdateProfileState>(
          builder: (context, state) {
            return Padding(
              padding: AppPadding.paddingHorizontalBody,
              child: SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      clipBehavior: Clip.antiAlias,
                      height: AppSize.h50,
                      width: WidthManager.w50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColor.secondaryColor,
                      ),
                      child: ProfileRepo.image(),
                    ),
                    SizedBox(width: WidthManager.w23),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          ProfileRepo.userName(),
                          style: AppTextStyle.medium(
                            size: AppTextSize.s33,
                            color: AppColor.white1Color,
                            height: 0,
                          ),
                        ),
                        Text(
                          ProfileRepo.userEmail(),
                          style: AppTextStyle.medium(
                            size: AppTextSize.s16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
