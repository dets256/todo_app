import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/features/auth/cubit/auth_cubit.dart';
import 'package:todo_app/features/auth/views/login_page.dart';
import '../cubit/task_cubit.dart';
import 'add_task_page.dart';
import 'dart:io';


class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {

  IconData getIcon(String icon) {
    switch (icon) {
      case 'work':
        return Icons.work;
      case 'study':
        return Icons.school;
      default:
        return Icons.task;
    }
  }

  @override
  void initState() {
    super.initState();
    context.read<TaskCubit>().loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Задачи"),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text("Как пользоваться"),
                  content: const Text(
                    "• Нажмите на задачу — отметить выполненной\n"
                    "• Зажмите задачу — удалить\n"
                    "• Иконка карандаша — редактировать",
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Понятно"),
                    )
                  ],
                ),
              );
            },
          ),
          IconButton(
            onPressed: () {
              context.read<AuthCubit>().logout();

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
          )
        ]
      ),
      body: BlocBuilder<TaskCubit, TaskState>(
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.tasks.isEmpty) {
            return const Center(child: Text("Задач нет"));
          }

          return ListView.builder(
            itemCount: state.tasks.length,
            itemBuilder: (context, index) {
              final task = state.tasks[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: ListTile(
                  leading: Icon(getIcon(task.icon)),

                  title: Text(
                    task.title,
                    style: TextStyle(
                      decoration: task.isDone ? TextDecoration.lineThrough : null,
                    ),
                  ),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(task.description),
                      Text(
                        "Приоритет: ${task.priority}",
                        style: TextStyle(
                          color: task.priority == 'high'
                              ? Colors.red
                              : task.priority == 'medium'
                                  ? Colors.orange
                                  : Colors.green,
                        ),
                      ),
                      if (task.date != null)
                        Text("Дата: ${task.date!.toString().split(' ')[0]}"),
                      Text(
                        "Место: ${task.category}",
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (task.image != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            File(task.image!),
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                        ),

                      const SizedBox(width: 8),

                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AddTaskPage(task: task),
                            ),
                          );

                          context.read<TaskCubit>().loadTasks();
                        },
                      ),
                    ],
                  ),

                  onTap: () {
                    print("TAP TASK: ${task.id}");
                    context.read<TaskCubit>().toggleTask(task);
                  },

                  onLongPress: () async {
                    print("LONG PRESS: ${task.id}");

                    final confirm = await showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text("Удалить задачу"),
                        content: const Text("Вы уверены, что хотите удалить?"),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text("Нет"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text("Да"),
                          ),
                        ],
                      ),
                    );

                    if (confirm == true) {
                      context.read<TaskCubit>().deleteTask(task.id);
                    }
                  },

                )
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskPage(),
            ),
          );

          context.read<TaskCubit>().loadTasks();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}