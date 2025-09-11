import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/storage/cache_helper.dart';
import 'package:ecommerce_app/core/storage/storage_key.dart';
import 'package:ecommerce_app/core/utils/app_asset_image.dart';
import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:ecommerce_app/features/profile/data/model/setting_card_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../favorites/view/my_favorites_view.dart';
import '../../../my_profile/view/my_profile_view.dart';
import '../../../orders/view/my_orders_view.dart';
import '../../../settings/view/settings_view.dart';

class ProfileRepo {
  static List<Widget> screens = [
    MyProfileView(),
    MyOrdersView(),
    MyFavoritesView(),
    SettingsView(),
  ];
  static final CacheHelper _cacheHelper = CacheHelper();

  static String userName() {
    return _cacheHelper.getData(key: StorageKey.name);
  }

  static String userEmail() {
    return _cacheHelper.getData(key: StorageKey.email);
  }

  static Widget image() {
    String? image = _cacheHelper.getData(key: StorageKey.imagepath);
    if (image == null) {
      return Image.asset(AppAssetImage.profile);
    } else {
      return Image.network(
        image,
        fit: BoxFit.cover,
      );
    }
  }

  static List<SettingCardModel> settingCardsData() {
    return List.generate(5, (index) {
      return SettingCardModel(
        icon: _getIcon(index),
        title: _getTitle(index),
      );
    });
  }

  static String _getTitle(int index) {
    switch (index) {
      case 0:
        return LanguageGlobalVar.myProfile.tr;
      case 1:
        return LanguageGlobalVar.myOrders.tr;
      case 2:
        return LanguageGlobalVar.myFavorites.tr;
      case 3:
        return LanguageGlobalVar.settings.tr;
      case 4:
        return LanguageGlobalVar.logOut.tr;
      default:
        return "";
    }
  }

  static String _getIcon(int index) {
    switch (index) {
      case 0:
        return AppAssetSvg.personal;
      case 1:
        return AppAssetSvg.orders;
      case 2:
        return AppAssetSvg.myFavorites;
      case 3:
        return AppAssetSvg.settings;
      case 4:
        return AppAssetSvg.logouticon;
      default:
        return "";
    }
  }
}
