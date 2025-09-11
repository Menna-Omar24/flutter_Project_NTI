
import '../../data/model/my_favorite_model.dart';

abstract class MyFavoriteState {}

class MyFavoriteLaoding extends MyFavoriteState {}

class MyFavoriteError extends MyFavoriteState {
  final String errMessage;

  MyFavoriteError({required this.errMessage});
}

class MyFavoriteSuccess extends MyFavoriteState {
  final MyFavoriteModel favorites;

  MyFavoriteSuccess({required this.favorites});
}
