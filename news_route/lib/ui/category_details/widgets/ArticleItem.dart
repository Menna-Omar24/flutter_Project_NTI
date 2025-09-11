import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../../core/resources/ColorManager.dart';
import '../../../model/ArticlesResponse/Article.dart';
import 'ArticleDetailsSheet.dart';
class ArticleItem extends StatelessWidget {
  Article article;
  ArticleItem(this.article);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        showModalBottomSheet(
            context: context,
            backgroundColor: ColorManager.blackColor,
            builder: (context) => ArticleDetailsSheet(),
        );
      },
      child: Container(
        padding: REdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: ColorManager.blackColor
          )
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: CachedNetworkImage(
                  imageUrl: article.urlToImage??"",
                  height: 220.h,
                  fit: BoxFit.fill,
                  width: double.infinity,
                  placeholder: (context, url) => Center(child: CircularProgressIndicator(),),
                  errorWidget: (context, url, error) => Center(child: Icon(
                    Icons.error,
                    color: Colors.red,
                    size: 60.sp,
                  ),),
              )
            ),
            SizedBox(height: 10.h,),
            Text(article.title??"",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700
            )),
            SizedBox(height: 10.h,),
            Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Text("By : ${article.author}",style: TextStyle(
                    color: ColorManager.greyColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500
                  ),),
                ),
                Expanded(
                  child: Text(timeago.format(DateTime.parse(article.publishedAt??"")),style: TextStyle(
                      color: ColorManager.greyColor,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500
                  )),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
