import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/explore_repo.dart';
import 'explore_state.dart';

class ExploreCubit extends Cubit<ExploreState> {
  final ExploreRepo repo;

  ExploreCubit(this.repo) : super(ExploreInitial());

  static ExploreCubit get(context) => BlocProvider.of(context);

  final Map<String, dynamic> categoryCache = {};

  void fetchCategory(String category) async {
    emit(ExploreLoading(category));

    final result = await repo.getArticles(category);
    result.fold((error) => emit(ExploreError(error, category)), (model) {
      categoryCache[category] = model;
      emit(ExploreSuccess(model, category));
    });
  }
}
