import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/remote/network/ApiManager.dart';
import '../../../core/resources/ColorManager.dart';
import '../../../model/CategoryModel.dart';
import '../widgets/ArticlesList.dart';

class CategoryDetailsWidget extends StatefulWidget {
  CategoryModel categoryModel;

  CategoryDetailsWidget(this.categoryModel);

  @override
  State<CategoryDetailsWidget> createState() => _CategoryDetailsWidgetState();
}

class _CategoryDetailsWidgetState extends State<CategoryDetailsWidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ApiManager.getSources(widget.categoryModel.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // loading
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Column(
            children: [
              Text(
                snapshot.error.toString(),
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {});
                },
                child: Text("Try Again"),
              ),
            ],
          );
        }
        if (snapshot.data?.status == "error") {
          // show response server error
          return Column(
            children: [
              Text(
                snapshot.data!.message!,
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {});
                },
                child: Text("Try Again"),
              ),
            ],
          );
        }
        var sources = snapshot.data?.sources ?? [];
        return Padding(
          padding: REdgeInsets.all(16),
          child: DefaultTabController(
            length: sources.length,
            child: Column(
              children: [
                TabBar(
                  dividerHeight: 0,
                  labelStyle: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 16.sp,
                        color: ColorManager.blackColor,
                      ),
                  unselectedLabelStyle: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 14.sp,
                        color: ColorManager.blackColor,
                      ),
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  tabs: sources
                      .map((source) => Tab(text: source.name))
                      .toList(),
                ),
                SizedBox(height: 16.h),
                Expanded(
                  child: TabBarView(
                    children: sources
                        .map((source) => ArticlesList(source.id ?? ""))
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
