import 'package:dartz/dartz.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/end_points.dart';
import '../models/explore_response_model.dart';

class ExploreRepo {
  final ApiHelper apiHelper = ApiHelper();

  Future<Either<String, ExploreResponseModel>> getArticles(
    String category,
  ) async {
    try {
      final queryCategory = category.toLowerCase() == "all"
          ? ""
          : category.toLowerCase();
      final response = await apiHelper.getNews(
        endPoint: EndPoints.topHeadlines,
        queryParameters: {
          'q': queryCategory.isEmpty ? 'all' : queryCategory,
          'apiKey': 'f1f3c88ba9da4500a4dcfedaf4cb449c',
        },
      );
      if (response.status) {
        final model = ExploreResponseModel.fromJson(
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

  Future<Either<String, ExploreResponseModel>> searchArticles(
    String query,
  ) async {
    try {
      final response = await apiHelper.getNews(
        endPoint: EndPoints.topHeadlines,
        queryParameters: {
          'q': query.isEmpty ? 'all' : query,
          'apiKey': 'f1f3c88ba9da4500a4dcfedaf4cb449c',
        },
      );
      if (response.status) {
        final model = ExploreResponseModel.fromJson(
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
