import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/features/home/cubit/most_popular_cubit/popular_state.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/end_points.dart';

class MostPopularCubit extends Cubit<MostPopularState> {
  MostPopularCubit() : super(MostPopularInitial());

  static MostPopularCubit get(context) => BlocProvider.of(context);

  Future<void> fetchMostPopular() async {
    emit(MostPopularLoading());
    try {
      final ApiResponse response = await ApiHelper().getNews(
        endPoint: EndPoints.topHeadlines,
        queryParameters: {
          "country": "us",
          "apiKey": "bcf5536b7fda418498e54c618ad4a9d3",
        },
      );

      if (response.status) {
        emit(MostPopularSuccess(response.data["articles"]));
      } else {
        emit(MostPopularError(response.message));
      }
    } catch (e) {
      emit(MostPopularError(e.toString()));
    }
  }
}
