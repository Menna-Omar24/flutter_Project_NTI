import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/utils/app_text_style.dart';

class CustomExplore extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;
  final String imageAvatar;

  const CustomExplore({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.imageAvatar,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyle.fs18Fw600CB,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4.h),
              Row(
                children: [
                  CircleAvatar(
                    radius: 8.r,
                    backgroundImage: imageAvatar.startsWith('http')
                        ? NetworkImage(imageAvatar)
                        : AssetImage(imageAvatar) as ImageProvider,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      subtitle,
                      style: AppTextStyle.fs12Fw400Cg,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),
        Container(
          width: 112.w,
          height: 80.h,
          child: image.startsWith('http')
              ? Image.network(image, fit: BoxFit.cover)
              : Image.asset(image, fit: BoxFit.cover),
        ),
      ],
    );
  }
}
