import 'package:first_project_usama/core/service/preferences_manger.dart';
import 'package:first_project_usama/core/storage_key.dart';
import 'package:first_project_usama/core/theme/dark_mode.dart';
import 'package:first_project_usama/core/theme/light_mode.dart';
import 'package:first_project_usama/core/theme/theme_controller.dart';
import 'package:first_project_usama/features/navigation/main_screens.dart';
import 'package:first_project_usama/features/tasks/components/tasks_controller.dart';
import 'package:first_project_usama/features/welcome/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PreferencesManger().init();
  String? username = PreferencesManger().getString(StorageKey.username);
  ThemeController().init();
  runApp(MyApp(username: username));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.username});
  final String? username;
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      builder: (context, ThemeMode themeMode, Widget? child) {
        return ChangeNotifierProvider<TasksController>(
          create: (_)=>TasksController()..init(),
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: lightMode,
            darkTheme: darkMode,
            themeMode: themeMode,
            title: 'Flutter Demo',
            home: username == null ? WelcomeScreen() : MainScreens(),
          ),
        );
      },
      valueListenable: ThemeController.themeNotifier,
    );
  }
}
