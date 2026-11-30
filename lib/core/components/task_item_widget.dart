import 'dart:convert';
import 'package:first_project_usama/core/enums/task_item_actions_enum.dart';
import 'package:flutter/material.dart';
import 'package:first_project_usama/core/widgets/custom_check_box.dart';
import 'package:first_project_usama/models/task_model.dart';
import 'package:first_project_usama/core/widgets/custom_text_form_field.dart';
import '../service/preferences_manger.dart';
import '../storage_key.dart';


class TaskItemWidget extends StatelessWidget {
  TaskItemWidget({
    super.key,
    required this.model,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  final TaskModel model;
  final Function(bool?) onTap;
  final Function onEdit;
  final Function(int) onDelete;

  late TextEditingController newTaskController = TextEditingController(
    text: model.taskName,
  );
  late TextEditingController descriptionController = TextEditingController(
    text: model.taskDescription,
  );
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Container(
      height: 56,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CustomCheckBox(
            value: model.isDone,
            onChanged: (bool? value) => onTap(value),
          ),

          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  model.taskName,
                  style: model.isDone
                      ? theme.textTheme.titleLarge
                      : theme.textTheme.titleMedium, // TextStyle(
                ),
                if (model.taskDescription.isNotEmpty)
                  Text(
                    model.taskDescription,
                    style: theme.textTheme.titleSmall,
                  ),
              ],
            ),
          ),
          PopupMenuButton<TaskItemActionsEnum>(
            icon: Icon(Icons.more_vert),
            onSelected: (value) async {
              switch (value) {
                case TaskItemActionsEnum.markAsDone:
                  onTap(!model.isDone);
                case TaskItemActionsEnum.edit:
                  final result = await _showAlertEdit(context, model);
                  if (result == true) {
                    onEdit();
                  }
                case TaskItemActionsEnum.delete:
                  await _showAlertDialog(context);
              }
            },
            itemBuilder: (context) => TaskItemActionsEnum.values.map((e) {
              return PopupMenuItem(value: e, child: Text(e.name));
            }).toList(),
          ),
        ],
      ),
    );
  }

  Future _showAlertDialog(BuildContext context) {
    return showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Delete Task'),
          content: Text('Are You Sure You Want Delete This Task'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('cancel'),
            ),
            TextButton(
              onPressed: () {
                onDelete(model.id);
                Navigator.pop(context);
              },
              child: Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  Future<bool?> _showAlertEdit(BuildContext context, TaskModel model) {
    bool highPriority = model.isHighPriority;
    GlobalKey<FormState> key = GlobalKey<FormState>();
    return showModalBottomSheet<bool>(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8,
              ),
              child: Form(
                key: key,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextFormField(
                      controller: newTaskController,
                      hintText: 'Finish UI design for login screen',
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please Enter Your Task';
                        }
                        return null;
                      },
                      title: 'Task Name',
                    ),
                    SizedBox(height: 10),
                    CustomTextFormField(
                      controller: descriptionController,
                      hintText:
                          'Finish onboarding UI and hand off to devs by Thursday.',
                      maxLines: 5,
                      title: 'Task Description',
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          'High Priority',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Spacer(),
                        Switch(
                          value: highPriority,
                          onChanged: (value) {
                            setState(() {
                              highPriority = value;
                            });
                          },
                          activeTrackColor: Color(0XFF15B86C),
                        ),
                      ],
                    ),
                    Spacer(),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0XFF15B86C),
                        foregroundColor: Color(0xffFFFCFC),
                        fixedSize: Size(MediaQuery.of(context).size.width, 40),
                      ),
                      onPressed: () async {
                        if (key.currentState?.validate() ?? false) {
                          final taskJson = PreferencesManger().getString(
                            StorageKey.tasks,
                          );
                          List<dynamic> listTasks = [];
                          if (taskJson != null) {
                            listTasks = jsonDecode(taskJson);
                          }
                          final newModel = TaskModel(
                            id: model.id,
                            taskName: newTaskController.text,
                            taskDescription: descriptionController.text,
                            isHighPriority: highPriority,
                            isDone: model.isDone,
                          );
                          final item = listTasks.firstWhere(
                            (e) => e['id'] == model.id,
                          );
                          final index = listTasks.indexOf(item);
                          listTasks[index] = newModel;
                          final taskEncode = jsonEncode(listTasks);
                          await PreferencesManger().setString(
                            StorageKey.tasks,
                            taskEncode,
                          );
                        }
                        Navigator.of(context).pop(true);
                      },
                      label: Text(
                        'Add Task',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                      icon: Icon(Icons.add),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
