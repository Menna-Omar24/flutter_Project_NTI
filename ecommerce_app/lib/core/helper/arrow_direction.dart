import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:get/get.dart';

abstract class ArrowDirection {
  static String arrowDirectionEnRight() {
    return Get.locale!.languageCode == "ar"
        ? AppAssetSvg.arrowLeft
        : AppAssetSvg.arrowRight;
  }

  static String arrowDirectionEnLeft() {
    return Get.locale!.languageCode == "ar"
        ? AppAssetSvg.arrowRight
        : AppAssetSvg.arrowLeft;
  }
}
