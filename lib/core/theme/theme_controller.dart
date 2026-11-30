import 'package:flutter/material.dart';

import '../service/preferences_manger.dart';

class ThemeController {
  static final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(
    ThemeMode.dark,
  );
  void init() {
    final result = PreferencesManger().getBool('theme') ?? true;
    themeNotifier.value = result ? ThemeMode.dark : ThemeMode.light;
  }

  static Future<void> toggleTheme() async {
    if (themeNotifier.value == ThemeMode.dark) {
      themeNotifier.value = ThemeMode.light;
      await PreferencesManger().setBool('theme', false);
    } else {
      themeNotifier.value = ThemeMode.dark;
      await PreferencesManger().setBool('theme', true);
    }
  }
}
