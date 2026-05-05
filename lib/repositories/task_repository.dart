import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/task_model.dart';

class TaskRepository {
  final supabase = Supabase.instance.client;

  Future<void> createTask(Task task) async {
    final user = supabase.auth.currentUser;

    await supabase.from('tasks').insert(
          task.toJson(user!.id),
        );
  }

  Future<List<Task>> getTasks() async {
    final user = supabase.auth.currentUser;

    final response = await supabase
        .from('tasks')
        .select()
        .eq('user_id', user!.id)
        .order('created_at', ascending: false);

    return (response as List)
        .map((e) => Task.fromJson(e))
        .toList();
  }

    Future<void> deleteTask(String id) async {
      await supabase.from('tasks').delete().eq('id', id);
    }

    Future<void> updateTaskStatus(String id, bool isDone) async {
      await supabase
          .from('tasks')
          .update({'is_done': isDone})
          .eq('id', id);
    }

}