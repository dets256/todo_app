import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../models/task_model.dart';
import '../cubit/task_cubit.dart';

DateTime? selectedDate;


class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  String priority = 'low';
  String category = 'work';
  String icon = 'task';

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Task")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Title"),
                validator: (v) => v!.isEmpty ? "Enter title" : null,
              ),
              TextFormField(
                controller: descController,
                decoration: const InputDecoration(labelText: "Description"),
              ),
              DropdownButtonFormField(
                value: priority,
                items: const [
                  DropdownMenuItem(value: 'low', child: Text('Low')),
                  DropdownMenuItem(value: 'medium', child: Text('Medium')),
                  DropdownMenuItem(value: 'high', child: Text('High')),
                ],
                onChanged: (v) => setState(() => priority = v!),
              ),

              DropdownButtonFormField(
                value: category,
                items: const [
                  DropdownMenuItem(value: 'work', child: Text('Work')),
                  DropdownMenuItem(value: 'study', child: Text('Study')),
                  DropdownMenuItem(value: 'home', child: Text('Home')),
                ],
                onChanged: (v) => setState(() => category = v!),
              ),

              DropdownButtonFormField(
                value: icon,
                items: const [
                  DropdownMenuItem(value: 'task', child: Text('Task')),
                  DropdownMenuItem(value: 'work', child: Text('Work')),
                  DropdownMenuItem(value: 'study', child: Text('Study')),
                ],
                onChanged: (v) => setState(() => icon = v!),
              ),

              DropdownButtonFormField(
                value: icon,
                items: const [
                  DropdownMenuItem(value: 'task', child: Text('Task')),
                  DropdownMenuItem(value: 'work', child: Text('Work')),
                  DropdownMenuItem(value: 'study', child: Text('Study')),
                ],
                onChanged: (v) => setState(() => icon = v!),
              ),

              Row(
                children: [
                  Text(
                    selectedDate == null
                        ? "No date"
                        : selectedDate.toString().split(' ')[0],
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                      );

                      if (picked != null) {
                        setState(() => selectedDate = picked);
                      }
                    },
                    child: const Text("Pick date"),
                  )
                ],
              ),

              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    final task = Task(
                      id: '',
                      title: titleController.text,
                      description: descController.text,
                      date: selectedDate,
                      isDone: false,
                      priority: priority,
                      category: category,
                      icon: icon,
                    );

                    context.read<TaskCubit>().addTask(task);

                    Navigator.pop(context);
                  }
                },
                child: const Text("Save"),
              )
            ],
          ),
        ),
      ),
    );
  }
}