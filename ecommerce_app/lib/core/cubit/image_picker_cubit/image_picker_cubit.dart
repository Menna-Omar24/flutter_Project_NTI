import 'package:ecommerce_app/core/route/app_route.dart';
import 'package:ecommerce_app/core/storage/cache_helper.dart';
import 'package:ecommerce_app/core/storage/storage_key.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import 'image_picker_state.dart';

class ImagePickerCubit extends Cubit<ImagePickerState> {
  ImagePickerCubit() : super(ImagePickerInit()) {
    getImageFromSharedPreference();
  }
  static ImagePickerCubit get(context) => BlocProvider.of(context);
  XFile? image;

  void getImageFromSharedPreference() {
    CacheHelper cacheHelper = CacheHelper();
    String? image = cacheHelper.getDataString(key: StorageKey.imagepath);
    if (image != null) {
      emit(ImagePickerGetFromStorage(imageUrl: image));
    }
  }

  void changeStateOfSelectImage() {
    if (image != null) {
      AppRoute.backFrom();
      emit(ImagePickerSelectImage(image: image!));
    }
  }

  void selectImage() {
    ImagePicker picker = ImagePicker();
    Get.dialog(
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: WidthManager.w20,
        children: [
          IconButton(
            onPressed: () async {
              image = await picker.pickImage(source: ImageSource.camera);
              changeStateOfSelectImage();
            },
            icon: Icon(
              Icons.camera,
              size: AppSize.h37,
            ),
          ),
          IconButton(
            onPressed: () async {
              image = await picker.pickImage(source: ImageSource.gallery);
              changeStateOfSelectImage();
            },
            icon: Icon(
              Icons.photo_library,
              size: AppSize.h37,
            ),
          ),
        ],
      ),
    );
  }
}
