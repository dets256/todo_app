import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/task_model.dart';

class TaskRepository {
  final supabase = Supabase.instance.client;

  Future<void> addTask(Task task) async {
  try {
    final user = supabase.auth.currentUser;

    final res = await supabase.from('tasks').insert(
      task.toJson(user!.id),
    );

    print("SUCCESS INSERT: $res");
  } catch (e) {
    print("ERROR INSERT: $e");
    rethrow;
  }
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

    Future<void> updateTask(Task task) async {
      await supabase
          .from('tasks')
          .update({
            'title': task.title,
            'description': task.description,
            'date': task.date?.toIso8601String(),
            'priority': task.priority,
            'category': task.category,
            'icon': task.icon,
            'image': task.image,
          })
          .eq('id', task.id);
    }

}