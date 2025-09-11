import 'package:ecommerce_app/features/home/data/model/slider_model.dart';

abstract class CarouselState {}

class CarouselInit extends CarouselState {}

class CarouselGetDataLoading extends CarouselState {}

class CarouselGetDataSuccess extends CarouselState {
  final List<SliderModel> data;

  CarouselGetDataSuccess({required this.data});
}

class CarouselGetDataFailure extends CarouselState {
  final String errMessage;

  CarouselGetDataFailure({required this.errMessage});
}

class CarouselChangeIndex extends CarouselState {}

class CarouselChangePage extends CarouselState {}
