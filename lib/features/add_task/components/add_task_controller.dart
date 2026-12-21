import 'package:first_project_usama/core/service/hive_storage_manger.dart';
import 'package:flutter/material.dart';
import '../../../models/task_model.dart';

class AddTaskController extends ChangeNotifier {
  TextEditingController newTaskController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  final GlobalKey<FormState> key = GlobalKey<FormState>();
  bool highPriority = true;


  void addTask(BuildContext context)async{
    if (key.currentState?.validate() ?? false) {
      List<TaskModel>listTasks =  HiveStorageManger().loadTasks();

      final model = TaskModel(
        id: listTasks.length + 1,
        taskName: newTaskController.text,
        taskDescription: descriptionController.text,
        isHighPriority: highPriority,
      );
      listTasks.add(model);
      await HiveStorageManger().save(listTasks);
      Navigator.of(context).pop(true);

    }
  }
  void toggle(bool value){
    highPriority=value;
    notifyListeners();
  }
}
