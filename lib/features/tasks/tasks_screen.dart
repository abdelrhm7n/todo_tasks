import 'package:first_project_usama/features/tasks/components/tasks_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:first_project_usama/core/components/task_list_widget.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<TasksController>();

    return Scaffold(
      appBar: AppBar(title: Text('To Do App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: controller.isLoading && controller.todoTasks.isNotEmpty
            ? Center(child: CircularProgressIndicator(color: Colors.white))
            : Consumer<TasksController>(
          builder: (context, value, child) {
            return TaskListWidget(
              tasks: value.todoTasks,
              onTap: (value, index) {
                controller.doneTodoTasks(value, index);
              },
              message: 'No Tasks Found',
              onDelete: (int id) {
                controller.deleteTask(id);
              },
              onEdit: () {
                controller.loadTasks();
              },
            );
          },
        ),
      ),
    );
  }
}
