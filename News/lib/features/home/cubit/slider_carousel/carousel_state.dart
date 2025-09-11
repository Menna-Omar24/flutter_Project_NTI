abstract class CarouselState {}

class CarouselInitial extends CarouselState {}

class CarouselLoading extends CarouselState {}

class CarouselSuccess extends CarouselState {
  final List<dynamic> articles;
  CarouselSuccess(this.articles);
}

class CarouselError extends CarouselState {
  final String message;
  CarouselError(this.message);
}

class CarouselChanged extends CarouselState {
  final int index;
  CarouselChanged(this.index);
}
