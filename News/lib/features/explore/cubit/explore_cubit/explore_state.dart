import '../../data/models/explore_response_model.dart';

abstract class ExploreState {}

class ExploreInitial extends ExploreState {}

class ExploreLoading extends ExploreState {
  final String category;

  ExploreLoading(this.category);
}

class ExploreSuccess extends ExploreState {
  final ExploreResponseModel model;
  final String category;

  ExploreSuccess(this.model, this.category);
}

class ExploreError extends ExploreState {
  final String message;
  final String category;

  ExploreError(this.message, this.category);
}
