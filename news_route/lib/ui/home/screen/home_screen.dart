import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/resources/AssetManager.dart';
import '../../../core/resources/StringsManager.dart';
import '../../../model/CategoryModel.dart';
import '../../category_details/screen/CategoryDetailsWidget.dart';
import '../widgets/CustomDrawer.dart';
import '../widgets/HomeWidget.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CategoryModel? categoryModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(showHomeWidget),
      appBar: AppBar(
        title: Text(
          categoryModel != null ? categoryModel!.title : StringsManager.home,
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(
              AssetManager.search,
              height: 24.h,
              width: 24.w,
            ),
          ),
        ],
      ),
      body: categoryModel != null
          ? CategoryDetailsWidget(categoryModel!)
          : HomeWidget(showCategoryDetails),
    );
  }

  showCategoryDetails(CategoryModel selectedCategory) {
    categoryModel = selectedCategory;
    setState(() {});
  }

  showHomeWidget() {
    categoryModel = null;
    Navigator.pop(context);
    setState(() {});
  }
}
