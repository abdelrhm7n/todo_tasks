import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:first_project_usama/core/service/preferences_manger.dart';
import 'package:first_project_usama/core/storage_key.dart';
import 'package:first_project_usama/models/task_model.dart';

class TasksController extends ChangeNotifier {
  bool isLoading = false;
  List<TaskModel> tasks = [];
  List<TaskModel> todoTasks = [];
  List<TaskModel> completeTasks = [];
  List<TaskModel> highPriorityTasks = [];
  int totalDoneTasks = 0;
  int allTasks = 0;
  double percent = 0;

  void init() {
    loadTasks();
  }

  void loadTasks() async {
    isLoading = true;
    final finalTask = PreferencesManger().getString(StorageKey.tasks);

    if (finalTask != null) {
      final taskAfterDecode = jsonDecode(finalTask) as List<dynamic>;
      tasks = taskAfterDecode.map((element) => TaskModel.fromJson(element)).toList();
      todoTasks = tasks.where((element) => element.isDone == false).toList();
      completeTasks = tasks.where((element) => element.isDone == true).toList();
      highPriorityTasks = tasks.where((element) => element.isHighPriority).toList();
       calculateTasks();
      isLoading = false;
      notifyListeners();
    }
  }

  void doneTasks(bool? value, int? index) async {
    if (index == null) return;
    tasks[index].isDone = value ?? false;
    calculateTasks();
    final updateTasks = tasks.map((e) => e.toJson()).toList();
    await PreferencesManger().setString(
      StorageKey.tasks,
      jsonEncode(updateTasks),
    );

    loadTasks();
    notifyListeners();
  }

  void doneTodoTasks(bool? value, int? index) async {
    if (index == null) return;
    todoTasks[index].isDone = value ?? false;
    calculateTasks();

    final newIndex = tasks.indexWhere((e) => e.id == todoTasks[index].id);
    tasks[newIndex] = todoTasks[index];
    await PreferencesManger().setString(StorageKey.tasks, jsonEncode(tasks));
    loadTasks();
  }

  void doneCompleteTasks(bool? value, int? index) async {
    if (index == null) return;
    completeTasks[index].isDone = value ?? false;
    final newIndex = tasks.indexWhere((e) => e.id == completeTasks[index].id);
    tasks[newIndex] = completeTasks[index];
    await PreferencesManger().setString(StorageKey.tasks, jsonEncode(tasks));
    loadTasks();
  }

  void doneHighPriorityTasks(bool? value, int? index) async {
    if (index == null) return;
    highPriorityTasks[index].isDone = value ?? false;
    final newIndex = tasks.indexWhere(
      (e) => e.id == highPriorityTasks[index].id,
    );
    tasks[newIndex] = highPriorityTasks[index];
    await PreferencesManger().setString(StorageKey.tasks, jsonEncode(tasks));
    loadTasks();
  }

  void deleteTask(int? id) async {
    if (id == null) return;
    tasks.removeWhere((e) => e.id == id);
    calculateTasks();
    todoTasks.removeWhere((element) => element.id == id);
    highPriorityTasks.removeWhere((element) => element.id == id);
    final updatedTask = tasks.map((e) => e.toJson()).toList();
    await PreferencesManger().setString(
      StorageKey.tasks,
      jsonEncode(updatedTask),
    );
    loadTasks();
  }

  void calculateTasks() {
    allTasks = tasks.length;
    totalDoneTasks = tasks.where((e) => e.isDone).length;
    percent = allTasks == 0 ? 0 : totalDoneTasks / allTasks;
    notifyListeners();
  }
}
