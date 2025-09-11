import 'dart:io';

import 'package:ecommerce_app/core/helper/device_width_height.dart';
import 'package:ecommerce_app/core/utils/app_asset_image.dart';
import 'package:ecommerce_app/core/utils/app_asset_svg.dart';
import 'package:ecommerce_app/core/utils/app_color.dart';
import 'package:ecommerce_app/core/utils/app_size.dart';
import 'package:ecommerce_app/core/utils/app_radius.dart';
import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

import '../cubit/image_picker_cubit/image_picker_cubit.dart';
import '../cubit/image_picker_cubit/image_picker_state.dart';

class CustomImagePicker extends StatelessWidget {
  const CustomImagePicker({super.key, required this.onSelected});
  final void Function(XFile image) onSelected;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ImagePickerCubit(),
      child: Builder(builder: (context) {
        return SizedBox(
          height: DeviceWidthHeight.percentageOfHeight(AppSize.h127),
          width: DeviceWidthHeight.percentageOfWidth(WidthManager.w127),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.r20),
                    color: AppColor.primaryColor,
                  ),
                  child: BlocConsumer<ImagePickerCubit, ImagePickerState>(
                    listener: (context, state) {
                      if (state is ImagePickerSelectImage) {
                        onSelected(state.image);
                      }
                    },
                    builder: (context, state) {
                      if (state is ImagePickerSelectImage) {
                        return Image.file(
                          File(state.image.path),
                          fit: BoxFit.cover,
                        );
                      } else if (state is ImagePickerGetFromStorage) {
                        return FancyShimmerImage(
                          shimmerBaseColor: AppColor.greyColor,
                          shimmerHighlightColor: AppColor.secondaryColor,
                          boxFit: BoxFit.cover,
                          imageUrl: state.imageUrl,
                        );
                      }
                      return
                          Image.asset(AppAssetImage.profile);
                    },
                  ),
                ),
              ),
              PositionedDirectional(
                bottom: -5,
                end: -5,
                child: InkWell(
                  onTap: ImagePickerCubit.get(context).selectImage,
                  child: Container(
                    height: AppSize.h26,
                    width: WidthManager.w26,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppRadius.r10,
                      ),
                      color: AppColor.secondaryColor,
                    ),
                    child: SvgPicture.asset(
                      AppAssetSvg.camera,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
