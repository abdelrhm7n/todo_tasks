import 'package:shared_preferences/shared_preferences.dart';

class PreferencesManger {
  static final PreferencesManger _instance = PreferencesManger._internal();

  factory PreferencesManger() {
    return _instance;
  }
  PreferencesManger._internal();

  late final SharedPreferences _preferences;

 Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  Future<bool> setString(String key, String value) {
    return _preferences.setString(key, value);
  }
  Future<bool> setBool(String key,value){
   return _preferences.setBool(key, value);
  }
  bool? getBool(String key){
   return _preferences.getBool(key);
  }

  String? getString(String key) {
    return _preferences.getString(key);
  }

  Future<bool> remove(String key) {
    return _preferences.remove(key);
  }
}
