import 'dart:convert';

import 'package:flutter/material.dart';

import '../../../core/service/preferences_manger.dart';
import '../../../core/storage_key.dart';
import '../../../models/task_model.dart';

class AddTaskController extends ChangeNotifier {
  TextEditingController newTaskController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  final GlobalKey<FormState> key = GlobalKey<FormState>();
  bool highPriority = true;


  void addTask(BuildContext context)async{
    if (key.currentState?.validate() ?? false) {
      final taskJson =  PreferencesManger().getString(StorageKey.tasks);
      List<dynamic> listTasks = [];
      if (taskJson != null) {
        listTasks = jsonDecode(taskJson);
      }
      final model = TaskModel(
        id: listTasks.length + 1,
        taskName: newTaskController.text,
        taskDescription: descriptionController.text,
        isHighPriority: highPriority,
      );
      final task = model.toJson();
      listTasks.add(task);
      final taskEncode = jsonEncode(listTasks);
      await PreferencesManger().setString(StorageKey.tasks, taskEncode);
      Navigator.of(context).pop(true);

    }
  }
  void toggle(bool value){
    highPriority=value;
    notifyListeners();
  }
}
