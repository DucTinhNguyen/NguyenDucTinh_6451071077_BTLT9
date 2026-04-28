import 'package:flutter/material.dart';
import '../controllers/task_controller.dart';
import '../widgets/task_item.dart';
import 'add_task_screen.dart';
import '../models/task.dart';

class HomeScreen extends StatelessWidget {
  final TaskController controller = TaskController();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("To-do List - 6451071077"),
      ),
      body: StreamBuilder<List<Task>>(
        stream: controller.getTasks(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final tasks = snapshot.data!;

          if (tasks.isEmpty) {
            return const Center(child: Text("Chưa có công việc"));
          }

          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              return TaskItem(
                task: tasks[index],
                controller: controller,
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskScreen(),
            ),
          );
        },
      ),
    );
  }
}