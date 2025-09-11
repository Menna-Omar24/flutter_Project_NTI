import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/resources/StringsManager.dart';
import '../../../model/CategoryModel.dart';
import 'CategoryItem.dart';

class HomeWidget extends StatelessWidget {
  void Function(CategoryModel categoryModel) onCategoryClicked;
  HomeWidget(this.onCategoryClicked);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(15),
      child: Column(
        children: [
          Text(StringsManager.welcomeMessage,style: Theme.of(context).textTheme.headlineMedium,),
          SizedBox(height: 16.h,),
          Expanded(
            child: ListView.separated(
                itemBuilder: (context, index) => CategoryItem(
                  onPress: (){
                    onCategoryClicked(CategoryModel.categories[index]);
                  },
                  categoryModel: CategoryModel.categories[index],
                  index: index,
                ),
                separatorBuilder: (context, index) => SizedBox(height: 16.h,),
                itemCount: CategoryModel.categories.length
            ),
          )
        ],
      ),
    );
  }
}
