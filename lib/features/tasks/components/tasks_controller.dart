import 'package:first_project_usama/core/service/hive_storage_manger.dart';
import 'package:flutter/material.dart';
import 'package:first_project_usama/models/task_model.dart';

import 'package:flutter/cupertino.dart';

class TasksController extends ChangeNotifier {
  bool isLoading = false;

  List<TaskModel> tasks = [];
  List<TaskModel> completeTasks = [];
  List<TaskModel> todoTasks = [];
  List<TaskModel> highPriorityTasks = [];

  int totalTask = 0;
  int totalDoneTasks = 0;
  double percent = 0;

  init() {
    _loadTasks();
  }

  void _loadTasks() async {
    isLoading = true;

    tasks = HiveStorageManger().loadTasks();

    _loadData();

    _calculatePercent();

    isLoading = false;

    notifyListeners();
  }

  void _loadData() async {
    todoTasks = tasks.where((element) => !element.isDone).toList();
    completeTasks = tasks.where((element) => element.isDone).toList();
    highPriorityTasks = tasks.where((element) => element.isHighPriority).toList();
    highPriorityTasks = highPriorityTasks.reversed.toList();
  }

  void doneTask(bool? value, int id) async {
    final index = tasks.indexWhere((e) => e.id == id);
    tasks[index].isDone = value ?? false;

    _loadData();
    _calculatePercent();

    HiveStorageManger().save(tasks);

    notifyListeners();
  }

  deleteTask(int? id) async {
    if (id == null) return;

    tasks.removeWhere((e) => e.id == id);

    _loadData();
    _calculatePercent();

    HiveStorageManger().save(tasks);

    notifyListeners();
  }

  _calculatePercent() {
    totalTask = tasks.length;
    totalDoneTasks = tasks.where((e) => e.isDone).length;
    percent = totalTask == 0 ? 0 : totalDoneTasks / totalTask;
  }

  clearTasks() {
    _loadTasks();
  }
}