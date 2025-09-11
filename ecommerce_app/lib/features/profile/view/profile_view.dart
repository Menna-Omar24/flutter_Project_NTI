import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/storage/cache_helper.dart';
import 'package:ecommerce_app/core/storage/storage_key.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_padding.dart';
import 'package:ecommerce_app/core/widget/custom_white_background.dart';
import 'package:ecommerce_app/features/profile/data/repo/profile_repo.dart';
import 'package:ecommerce_app/features/profile/view/widget/custom_profile_app_bar.dart';
import 'package:ecommerce_app/features/profile/view/widget/custom_setting_card.dart';
import 'package:flutter/material.dart';

import '../../welcome/view/welcome_view.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          CustomProfileAppBar(),
          Expanded(
            child: CustomWhiteBackground(
              child: Padding(
                padding: AppPadding.paddingHorizontalBody,
                child: Column(
                  children: [
                    SizedBox(
                      height: AppSize.h34,
                    ),
                    Column(
                      spacing: AppSize.h27,
                      children: List.generate(
                        ProfileRepo.settingCardsData().length - 1,
                        (index) => CustomSettingCard(
                          onTap: () {
                            AppRoute.navigateTo(ProfileRepo.screens[index]);
                          },
                          model: ProfileRepo.settingCardsData()[index],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSize.h27,
                      ),
                      child: Divider(
                        color: AppColor.primaryColor,
                      ),
                    ),
                    CustomSettingCard(
                      isEnd: false,
                      model: ProfileRepo.settingCardsData()[
                          ProfileRepo.settingCardsData().length - 1],
                      onTap: () async {
                        CacheHelper cacheHelper = CacheHelper();
                        await cacheHelper.saveData(
                          key: StorageKey.isLogin,
                          value: false,
                        );
                        await cacheHelper.removeData(
                          key: StorageKey.accesstoken,
                        );
                        await cacheHelper.removeData(
                          key: StorageKey.refreshtoken,
                        );
                        await cacheHelper.removeData(
                          key: StorageKey.imagepath,
                        );
                        await cacheHelper.removeData(
                          key: StorageKey.email,
                        );
                        await cacheHelper.removeData(
                          key: StorageKey.phone,
                        );
                        AppRoute.navigateToAndRemoveAllScreenFromStack(
                          WelcomeView(),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
