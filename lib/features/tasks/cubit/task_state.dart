part of 'task_cubit.dart';

class TaskState {
  final List<Task> tasks;
  final bool loading;

  TaskState({
    this.tasks = const [],
    this.loading = false,
  });

  TaskState copyWith({
    List<Task>? tasks,
    bool? loading,
  }) {
    return TaskState(
      tasks: tasks ?? this.tasks,
      loading: loading ?? this.loading,
    );
  }
}