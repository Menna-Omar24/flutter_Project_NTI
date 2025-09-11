import 'package:dartz/dartz.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/end_points.dart';
import '../models/article_response_model.dart';

class NewsRepo {
  ApiHelper apiHelper = ApiHelper();

  Future<Either<String, ArticlesResponseModel>> getEveryThing(String q) async {
    try {
      var response = await apiHelper.getNews(
        endPoint: EndPoints.everything,
        queryParameters: {
          'q': q.isEmpty ? 'all' : q,
          'apiKey': 'a4323dcbb3454ccc804a6bc86f074a9b',
        },
      );

      if (response.status) {
        ArticlesResponseModel model = ArticlesResponseModel.fromJson(
          response.data as Map<String, dynamic>,
        );
        return Right(model);
      } else {
        return Left(response.message);
      }
    } catch (e) {
      return Left(ApiResponse.fromError(e).message);
    }
  }
}
