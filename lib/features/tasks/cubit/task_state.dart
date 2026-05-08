part of 'task_cubit.dart';

class TaskState {
  final List<Task> tasks;
  final bool loading;
  final String searchQuery;

  TaskState({
    this.tasks = const [],
    this.loading = false,
    this.searchQuery = '',
  });

  TaskState copyWith({
    List<Task>? tasks,
    bool? loading,
    String? searchQuery,
  }) {
    return TaskState(
      tasks: tasks ?? this.tasks,
      loading: loading ?? this.loading,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}