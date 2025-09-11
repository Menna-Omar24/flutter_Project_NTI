import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../model/ArticlesResponse/ArticlesResponse.dart';
import '../../../model/SourcesResponse/SourcesResponse.dart';
import 'constants.dart';

class ApiManager{

  static Future<SourcesResponse?> getSources(String category)async{
    Uri url = Uri.https(domain,"/v2/top-headlines/sources",{
      "apiKey":apiKey,
      "category":category
    });
    var response = await http.get(url);
    var json = jsonDecode(response.body);
    print(json);
    var sourcesResponse = SourcesResponse.fromJson(json);
    return sourcesResponse;
  }

  static Future<ArticlesResponse> getArticles(String source)async{
    //?sources=football-italia&apiKey=d3e16e322c2e4c00b4b4f4967c290a7f
    Uri url = Uri.https(domain,"/v2/everything",{
      "apiKey":apiKey,
      "sources":source
    });
    
    var response = await http.get(url);
    var json = jsonDecode(response.body);
    var articlesResponse = ArticlesResponse.fromJson(json);
    return articlesResponse;
  }
}