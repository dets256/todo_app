import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../models/task_model.dart';
import '../../../repositories/task_repository.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  final TaskRepository repository;

  TaskCubit(this.repository) : super(TaskState());

  Future<void> loadTasks() async {
    emit(state.copyWith(loading: true));

    final tasks = await repository.getTasks();

    emit(state.copyWith(tasks: tasks, loading: false));
  }

  Future<void> addTask(Task task) async {
    await repository.createTask(task);
    await loadTasks();
  }
}