import 'package:first_project_usama/core/components/task_list_widget.dart';
import 'package:first_project_usama/features/tasks/components/tasks_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CompletedScreen extends StatelessWidget {
  const CompletedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<TasksController>();

    return Scaffold(
      appBar: AppBar(title: Text('Completed Tasks')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: controller.isLoading && controller.completeTasks.isNotEmpty
            ? Center(child: CircularProgressIndicator(color: Colors.white))
            : Consumer<TasksController>(
          builder: (context, value, child) {
            return TaskListWidget(
              tasks: value.completeTasks,
              onTap: (value, index) {
                controller.doneCompleteTasks(value, index);
              },
              message: 'No Tasks Found',
              onDelete: (int id) {
                controller.deleteTask(id);
              },
              onEdit: () {
                controller.init();
              },
            );
          },
        ),
      ),
    );
  }
}
