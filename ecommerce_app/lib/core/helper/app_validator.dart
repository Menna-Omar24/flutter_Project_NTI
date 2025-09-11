import 'package:ecommerce_app/core/helper/app_regex.dart';
import 'package:ecommerce_app/core/localization/language_globale_var.dart';
import 'package:get/get.dart';

abstract class AppValidator {
  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return LanguageGlobalVar.pleaseEnterYourEmail.tr;
    } else if (!AppRegex.isEmailValid(value)) {
      return LanguageGlobalVar.pleaseEnterValidateEmail.tr;
    } else {
      return null;
    }
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return LanguageGlobalVar.pleaseEnterYourPassword.tr;
    } else if (!AppRegex.isPasswordValid(value)) {
      return LanguageGlobalVar.pleaseEnterValidatePassword.tr;
    } else {
      return null;
    }
  }

  static String? confirmPasswordValidator(String? value, String? match) {
    if (value == null || value.isEmpty) {
      return LanguageGlobalVar.pleaseEnterYourPassword.tr;
    } else if (!AppRegex.isPasswordValid(value)) {
      return LanguageGlobalVar.pleaseEnterValidatePassword.tr;
    } else if (value != match) {
      return LanguageGlobalVar.pleaseEnterValidateConfirmPassword.tr;
    } else {
      return null;
    }
  }

  static String? mobileNumberValidator(String? value) {
    if (value == null || value.isEmpty) {
      return LanguageGlobalVar.pleaseEnterOurMobile.tr;
    } else if (!AppRegex.isPhoneNumberValid(value)) {
      return LanguageGlobalVar.pleaseEnterValidateMobile.tr;
    } else {
      return null;
    }
  }

  static String? fullNameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return LanguageGlobalVar.pleaseEnterOurFullName.tr;
    } else if (value.length <= 5) {
      return LanguageGlobalVar.pleaseEnterValidateFullName.tr;
    } else {
      return null;
    }
  }
}
