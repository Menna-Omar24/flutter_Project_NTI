import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/resources/AssetManager.dart';
import '../../../core/resources/ColorManager.dart';
import '../../../core/resources/StringsManager.dart';


class CustomDrawer extends StatelessWidget {
  void Function() onPress;
  CustomDrawer(this.onPress);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        backgroundColor: ColorManager.blackColor,
        child: Column(
          children: [
            Container(
              padding: REdgeInsets.symmetric(vertical: 65),
              width: double.infinity,
              alignment: Alignment.center,
              color: ColorManager.whiteColor,
              child: Text(StringsManager.appTitle,style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700
              ),),
            ),
            SizedBox(height: 16.h,),
            InkWell(
              onTap: (){
                onPress();
              },
              child: Padding(
                padding: REdgeInsetsDirectional.only(start:16 ),
                child: Row(
                  children: [
                    SvgPicture.asset(AssetManager.home,
                    height: 24.h,
                    width: 24.w,
                    ),
                    SizedBox(width: 5.w,),
                    Text(StringsManager.goToHome,style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 20.sp,
                      color: ColorManager.whiteColor
                    ),)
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
