import 'package:flutter/material.dart';
import '../models/task.dart';
import '../controllers/task_controller.dart';

class TaskItem extends StatelessWidget {
  final Task task;
  final TaskController controller;

  const TaskItem({
    super.key,
    required this.task,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(task.id),
      onDismissed: (_) {
        controller.deleteTask(task.id);
      },
      background: Container(color: Colors.red),
      child: CheckboxListTile(
        title: Text(
          task.title,
          style: TextStyle(
            decoration:
            task.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        value: task.isDone,
        onChanged: (value) {
          controller.updateTask(task.id, value!);
        },
      ),
    );
  }
}