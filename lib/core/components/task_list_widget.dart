import 'package:first_project_usama/core/components/task_item_widget.dart';
import 'package:first_project_usama/models/task_model.dart';
import 'package:flutter/material.dart';

class TaskListWidget extends StatelessWidget {
  const TaskListWidget({
    super.key,
    required this.tasks,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
    required this.message,
  });
  final List<TaskModel> tasks;
  final Function(bool?, int?) onTap;
  final Function(int) onDelete;
  final Function onEdit;
  final String message;

  @override
  Widget build(BuildContext context) {
    return tasks.isEmpty
        ? Center(
            child: Text(
              message,
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          )
        : ListView.separated(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              return TaskItemWidget(
                model: tasks[index],
                onTap: (bool? value) => onTap(value, index),
                onDelete: (int id) {
                  onDelete(id);
                }, onEdit:() {
                  onEdit();
              },
              );
            },
            separatorBuilder: (BuildContext context, int index) =>
                SizedBox(height: 8),
          );
  }
}
