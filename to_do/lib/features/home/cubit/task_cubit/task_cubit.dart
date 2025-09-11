import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do/features/home/cubit/task_cubit/task_state.dart';

import '../../data/repo/home_repo.dart';

class TasksCubit extends Cubit<TasksState> {
  TasksCubit() : super(TasksInitial());

  static TasksCubit get(context) => BlocProvider.of(context);

  getTasks() async {
    HomeRepo homeRepo = HomeRepo();
    emit(TasksLoading());
    var response = await homeRepo.getTasks();
    response.fold(
      (error) => emit(TasksError(error: error)),
      (tasks) => emit(TasksSuccess(tasks: tasks)),
    );
  }
}
