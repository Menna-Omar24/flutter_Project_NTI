import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repo/my_favorite_repo.dart';
import 'my_favorite_state.dart';

class MyFavoriteCubit extends Cubit<MyFavoriteState> {
  MyFavoriteCubit() : super(MyFavoriteLaoding()) {
    getData();
  }
  static MyFavoriteCubit get(context) => BlocProvider.of(context);
  MyFavoriteRepo repo = MyFavoriteRepo();

  void getData() async {
    emit(MyFavoriteLaoding());
    var res = await repo.getFavorite();

    res.fold((err) => emit(MyFavoriteError(errMessage: err)),
        (success) => emit(MyFavoriteSuccess(favorites: success)));
  }
}
