import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/remote/network/ApiManager.dart';
import 'ArticleItem.dart';

class ArticlesList extends StatefulWidget {
  String sourceId;
  ArticlesList(this.sourceId);

  @override
  State<ArticlesList> createState() => _ArticlesListState();
}

class _ArticlesListState extends State<ArticlesList> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: ApiManager.getArticles(widget.sourceId),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            // loading
            return Center(child: CircularProgressIndicator(),);
          }
          else if(snapshot.hasError){
            // error
            return Column(
              children: [
                Text(snapshot.error.toString(),style: TextStyle(
                    color: Colors.black,
                    fontSize: 20
                ),),
                ElevatedButton(onPressed: (){
                  setState(() {

                  });
                }, child: Text("Try Again"))
              ],
            );
          }
          //success
          if(snapshot.data?.status == "error"){
            return Column(
              children: [
                Text(snapshot.data?.message??"",style: TextStyle(
                    color: Colors.black,
                    fontSize: 20
                ),),
                ElevatedButton(onPressed: (){
                  setState(() {

                  });
                }, child: Text("Try Again"))
              ],
            );
          }
          var articles = snapshot.data?.articles??[];
          return ListView.separated(
              itemBuilder: (context, index) => ArticleItem(articles[index]),
              separatorBuilder:(context, index) => SizedBox(height: 16.h,),
              itemCount: articles.length
          );
        },
    );
  }
}
