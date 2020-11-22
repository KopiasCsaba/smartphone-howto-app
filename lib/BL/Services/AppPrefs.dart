import 'package:shared_preferences/shared_preferences.dart';

class AppPrefs {
  static final AppPrefs _singleton = AppPrefs._internal();

  factory AppPrefs() {
    return _singleton;
  }

  AppPrefs._internal();

  SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }
}
