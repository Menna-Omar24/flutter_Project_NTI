import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repo/news_repo.dart';
import 'news_state.dart';

class NewsCubit extends Cubit<NewsState>
{
  NewsCubit() : super(NewsInitial());
  static NewsCubit get(context) => BlocProvider.of(context);

  final searchController = TextEditingController();
  getNews()async
  {
    NewsRepo newsRepo = NewsRepo();
    emit(NewsLoading());
    var response = await newsRepo.getEveryThing(searchController.text);
    response.fold(
            (error)=> emit(NewsError(error)),
            (model)=> emit(NewsSuccess( model))
    );
  }
}