import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../models/task_model.dart';
import '../cubit/task_cubit.dart';
import 'package:image_picker/image_picker.dart';


class AddTaskPage extends StatefulWidget {

  final Task? task;

  const AddTaskPage({super.key, this.task});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  String priority = 'low';
  String category = 'work';
  String icon = 'task';
  DateTime? selectedDate;
  String? imagePath;



  @override
void initState() {
  super.initState();

  if (widget.task != null) {
    titleController.text = widget.task!.title;
    descController.text = widget.task!.description;
    priority = widget.task!.priority;
    category = widget.task!.category;
    icon = widget.task!.icon;
    selectedDate = widget.task!.date;
    imagePath = widget.task!.image;
  }
}

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Добавить задачу")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: "Название"),
                  validator: (v) => v!.isEmpty ? "Введите описание" : null,
                ),
                TextFormField(
                  controller: descController,
                  decoration: const InputDecoration(labelText: "Описание"),
                ),
                ExpansionTile(
                  title: const Text("Приоритетность"),
                  children: [
                    RadioListTile(
                      title: const Text("Низкий"),
                      value: 'low',
                      groupValue: priority,
                      onChanged: (v) => setState(() => priority = v!),
                    ),
                    RadioListTile(
                      title: const Text("Средний"),
                      value: 'medium',
                      groupValue: priority,
                      onChanged: (v) => setState(() => priority = v!),
                    ),
                    RadioListTile(
                      title: const Text("Высокий"),
                      value: 'high',
                      groupValue: priority,
                      onChanged: (v) => setState(() => priority = v!),
                    ),
                  ],
                ),
            
                ExpansionTile(
                  title: const Text("Место"),
                  children: [
                    RadioListTile(
                      title: const Text("Работа"),
                      value: 'work',
                      groupValue: category,
                      onChanged: (v) => setState(() => category = v!),
                    ),
                    RadioListTile(
                      title: const Text("Учёба"),
                      value: 'study',
                      groupValue: category,
                      onChanged: (v) => setState(() => category = v!),
                    ),
                    RadioListTile(
                      title: const Text("Дом"),
                      value: 'home',
                      groupValue: category,
                      onChanged: (v) => setState(() => category = v!),
                    ),
                    RadioListTile(
                      title: const Text("Другое"),
                      value: 'other',
                      groupValue: category,
                      onChanged: (v) => setState(() => category = v!),
                    ),
                  ],
                ),
            
                
            
                Row(
                  children: [
                    Text(
                      selectedDate == null
                          ? "Без даты"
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
                      child: const Text("Выбрать срок"),
                    )
                  ],
                ),
            
                if (imagePath != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        File(imagePath!),
                        height: 120,
                      ),
                    ),
                  ),
            
                ElevatedButton(
                  onPressed: () async {
                    final picker = ImagePicker();
                    final picked = await picker.pickImage(source: ImageSource.gallery);
            
                    print("PICKED IMAGE: ${picked?.path}");
            
                    if (picked != null) {
                      setState(() {
                        imagePath = picked.path;
                      });
                    }
                  },
                  child: const Text("Выбрать фото"),
                ),
            
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    final newTask = Task(
                      id: widget.task?.id ?? '',
                      title: titleController.text,
                      description: descController.text,
                      date: selectedDate,
                      isDone: widget.task?.isDone ?? false,
                      priority: priority,
                      category: category,
                      icon: icon,
                      image: imagePath,
                    );
            
                    if (widget.task == null) {
                      await context.read<TaskCubit>().addTask(newTask);
                    } else {
                      await context.read<TaskCubit>().updateTask(newTask);
                    }
            
                    Navigator.pop(context);
                  }
                },
                  
                  child: const Text("Сохранить"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}