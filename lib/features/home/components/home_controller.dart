import 'package:flutter/material.dart';
import 'package:first_project_usama/core/service/preferences_manger.dart';

import '../../../core/storage_key.dart';

class HomeController extends ChangeNotifier {

  String? username;
  String? userImagePath;


  void init() {
    loadUserName();
    notifyListeners();
  }

  void loadUserName() async {
    username = PreferencesManger().getString(StorageKey.username);
    userImagePath = PreferencesManger().getString(StorageKey.userImage);
    notifyListeners();
  }
}




