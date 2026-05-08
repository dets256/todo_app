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
    await repository.addTask(task);
    await loadTasks();
  }

  Future<void> deleteTask(String id) async {
  await repository.deleteTask(id);
  await loadTasks();
  }

  Future<void> toggleTask(Task task) async {
    await repository.updateTaskStatus(task.id, !task.isDone);
    await loadTasks();
  }

  Future<void> updateTask(Task task) async {
    await repository.updateTask(task);
    await loadTasks();
  }
  
  void search(String query) {
  emit(state.copyWith(searchQuery: query));
}

}