import 'package:first_project_usama/core/constants/constants.dart';
import 'package:first_project_usama/models/task_model.dart';
import 'package:hive_ce_flutter/adapters.dart';

class HiveStorageManger {
  static final HiveStorageManger _instance = HiveStorageManger._();

  HiveStorageManger._();

  factory HiveStorageManger() {
    return _instance;
  }

  late Box<TaskModel> _taskBox;

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TaskModelAdapter());
    _taskBox = await Hive.openBox<TaskModel>(Constants.taskNameCollection);
  }

  Future<void> save(List<TaskModel> list) async {
    await _taskBox.clear();
    await _taskBox.addAll(list);
  }

  List<TaskModel> loadTasks() {
    return _taskBox.values.toList();
  }

  Future<void> clear() async {
    await _taskBox.clear();
  }
}
