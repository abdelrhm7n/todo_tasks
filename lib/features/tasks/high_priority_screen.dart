import 'package:first_project_usama/core/components/task_list_widget.dart';
import 'package:first_project_usama/features/tasks/components/tasks_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HighPriorityScreen extends StatelessWidget {
  const HighPriorityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<TasksController>();

    return Scaffold(
      appBar: AppBar(title: Text('To Do Tasks')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child:
        controller.isLoading && controller.highPriorityTasks.isNotEmpty
            ? Center(child: CircularProgressIndicator(color: Colors.white))
            : Consumer<TasksController>(
          builder: (context, value, child) {
            return TaskListWidget(
              tasks: value.highPriorityTasks,
              onTap: (value, index) async {
                controller.doneHighPriorityTasks(value, index);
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
