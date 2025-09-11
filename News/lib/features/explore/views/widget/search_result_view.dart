import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news/core/utils/app_color.dart';
import 'package:news/core/utils/app_text_style.dart';

class SearchResultView extends StatelessWidget {
  final String query;
  final List<Map<String, dynamic>> results;

  const SearchResultView({
    super.key,
    required this.query,
    required this.results,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search results", style: AppTextStyle.fs20Fw600CBl),
        backgroundColor: AppColor.lightWhite,
        elevation: 0,
      ),
      body: results.isEmpty
          ? Center(
        child: Text(
          "No results found for \"$query\"",
          style: AppTextStyle.fs48Fw700CBl,
        ),
      )
          : ListView.separated(
        padding: EdgeInsets.all(16.w),
        itemCount: results.length,
        separatorBuilder: (_, __) => SizedBox(height: 12.h),
        itemBuilder: (context, index) {
          final item = results[index];
          return ListTile(
            leading: Image.asset(item['image'], width: 60.w),
            title: Text(item['title']),
            subtitle: Text(item['subtitle']),
          );
        },
      ),
    );
  }
}
