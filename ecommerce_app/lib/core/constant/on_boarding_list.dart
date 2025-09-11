import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:ecommerce_app/core/utils/app_asset_image.dart';
import 'package:ecommerce_app/features/on_boarding/data/model/on_boarding_model.dart';
import 'package:get/get.dart';

List<OnBoardingModel> kListOfOnBoarding = [
  OnBoardingModel(
    title: LanguageGlobalVar.onboardingTitle1.tr,
    description: LanguageGlobalVar.onboardingDesc1.tr,
    image: AppAssetImage.onBoarding1,
    icon: AppAssetSvg.onBoardingIcon1,
  ),
  OnBoardingModel(
    title: LanguageGlobalVar.onboardingTitle2.tr,
    description: LanguageGlobalVar.onboardingDesc2.tr,
    image: AppAssetImage.onBoarding2,
    icon: AppAssetSvg.onBoardingIcon2,
  ),
  OnBoardingModel(
    title: LanguageGlobalVar.onboardingTitle3.tr,
    description: LanguageGlobalVar.onboardingDesc3.tr,
    image: AppAssetImage.onBoarding3,
    icon: AppAssetSvg.onBoardingIcon3,
  ),
];
