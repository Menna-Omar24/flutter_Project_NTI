import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';


import '../../../core/resources/AssetManager.dart';
import '../../../core/resources/ColorManager.dart';
import '../../../core/resources/StringsManager.dart';
import '../../../model/CategoryModel.dart';

class CategoryItem extends StatelessWidget {
  int index;
  CategoryModel categoryModel;
  void Function() onPress;
  CategoryItem({required this.index,required this.categoryModel,required this.onPress});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: index.isEven?TextDirection.ltr:TextDirection.rtl,
      child: Container(
        clipBehavior: Clip.antiAlias,
        height: 198.h,
        padding: REdgeInsetsDirectional.only(end: 16),
        decoration: BoxDecoration(
          color: ColorManager.blackColor,
          borderRadius: BorderRadius.circular(24.r)
        ),
        child: Row(
          children: [
            Image.asset(categoryModel.imagePath,
            matchTextDirection: true,
            height: 198.h,
              width: 170.w,
              fit: BoxFit.fill,
            ),
            SizedBox(width: 5.w,),
            Expanded(
              child: Padding(
                padding: REdgeInsets.symmetric(vertical: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(categoryModel.title,style: Theme.of(context).textTheme.titleMedium,),
                    ElevatedButton(
                        onPressed: onPress,
                        style: ElevatedButton.styleFrom(
                          padding: REdgeInsetsDirectional.only(start: 10),
                          backgroundColor: ColorManager.whiteColor.withOpacity(0.5)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(StringsManager.viewAll,style: Theme.of(context).textTheme.headlineMedium,),
                            CircleAvatar(
                              radius: 30.r,
                              backgroundColor: ColorManager.whiteColor,
                              child: SvgPicture.asset(AssetManager.arrow,
                                height: 24.h,
                                width: 24.w,
                                matchTextDirection: true,
                              ),
                            )
                          ],
                        )
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
