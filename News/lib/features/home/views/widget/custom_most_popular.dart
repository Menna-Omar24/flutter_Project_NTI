import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:news/core/utils/app_assets.dart';

import '../../../../core/utils/app_text_style.dart';

class CustomMostPopular extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;

  const CustomMostPopular({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    final bool isNetworkImage =
        image.isNotEmpty &&
        (image.startsWith('http') || image.startsWith('https'));

    return SizedBox(
      width: 242.w,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: isNetworkImage
                ? CachedNetworkImage(
                    imageUrl: image,
                    height: 200.h,
                    width: 242.w,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => SizedBox(
                      height: 200.h,
                      width: 242.w,
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (context, url, error) => Image.asset(
                      AppAssets.popular1,
                      height: 200.h,
                      width: 242.w,
                      fit: BoxFit.cover,
                    ),
                  )
                : Image.asset(
                    image.isNotEmpty ? image : 'assets/images/placeholder.png',
                    height: 200.h,
                    width: 242.w,
                    fit: BoxFit.cover,
                  ),
          ),
          SizedBox(height: 8.h),
          Text(
            title,
            style: AppTextStyle.fs20Fw600CBl,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 5.h),
          Text(
            subtitle,
            style: AppTextStyle.fs14Fw400Cg,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
