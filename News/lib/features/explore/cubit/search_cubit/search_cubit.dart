import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repo/explore_repo.dart';
import 'search_state.dart';
import '../../data/models/explore_response_model.dart';

class SearchCubit extends Cubit<SearchState> {
  final ExploreRepo repo;

  SearchCubit(this.repo) : super(SearchInitial());

  static SearchCubit get(context) => BlocProvider.of(context);

  void searchArticles(String query) async {
    if (query.isEmpty) {
      emit(SearchSuccess([]));
      return;
    }

    emit(SearchLoading());
    final result = await repo.searchArticles(query);
    result.fold(
      (failure) => emit(SearchError(failure)),
      (data) => emit(SearchSuccess(data.articles ?? [])),
    );
  }

  List<Articles> filterByCategory(List<Articles> articles, String category) {
    if (category == "All") return articles;

    return articles.where((article) {
      final title = article.title?.toLowerCase() ?? '';
      final desc = article.description?.toLowerCase() ?? '';
      return title.contains(category.toLowerCase()) ||
          desc.contains(category.toLowerCase());
    }).toList();
  }
}
