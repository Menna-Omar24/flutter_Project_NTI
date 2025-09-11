import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network/api_helper.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/end_points.dart';
import 'carousel_state.dart';

class CarouselCubit extends Cubit<CarouselState> {
  CarouselCubit() : super(CarouselInitial());

  static CarouselCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;
  List<dynamic> articles = [];

  final CarouselSliderController controller = CarouselSliderController();

  Future<void> fetchCarouselNews() async {
    emit(CarouselLoading());
    try {
      final ApiResponse response = await ApiHelper().getNews(
        endPoint: EndPoints.everything,
        queryParameters: {
          "q": "technology",
          "apiKey": "836086f05b344448a16dd41ee51c6320",
          "pageSize": 3,
        },
      );

      if (response.status) {
        articles = response.data["articles"] ?? [];
        emit(CarouselSuccess(articles));
      } else {
        emit(CarouselError(response.message));
      }
    } catch (e) {
      emit(CarouselError(e.toString()));
    }
  }

  void changeIndex(int index) {
    currentIndex = index;
    emit(CarouselChanged(currentIndex));
  }
}
