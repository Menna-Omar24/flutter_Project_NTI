import 'package:ecommerce_app/features/home/data/repo/home_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'best_seller_state.dart';

class BestSellerCubit extends Cubit<BestSellerState> {
  BestSellerCubit() : super(BestSellerLoading()) {
    getData();
  }
  static BestSellerCubit get(context) => BlocProvider.of(context);
  HomeRepo repo = HomeRepo();
  void getData() async {
    emit(BestSellerLoading());
    var res = await repo.getBestSeller();

    res.fold(
      (error) => emit(
        BestSellerFailing(
          errMessage: error,
        ),
      ),
      (success) => emit(
        BestSellerSuccess(
          data: success,
        ),
      ),
    );
  }
}
