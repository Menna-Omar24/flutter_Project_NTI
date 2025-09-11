abstract class MostPopularState {}

class MostPopularInitial extends MostPopularState {}

class MostPopularLoading extends MostPopularState {}

class MostPopularSuccess extends MostPopularState {
  final List articles;
  MostPopularSuccess(this.articles);
}

class MostPopularError extends MostPopularState {
  final String message;
  MostPopularError(this.message);
}
