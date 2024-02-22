import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPrefs extends ChangeNotifier {
  static final AppPrefs _singleton = AppPrefs._internal();

  factory AppPrefs() {
    return _singleton;
  }

  AppPrefs._internal();

  static const _COMPLETED_EXERCISES = "completed_exercises";
  static const _SHARE_COUNT = "share_count";
  static const _RSS_CONTENT = "rss_content";
  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  void setExerciseCompleted(String name) {
    List<String> completed = getCompletedExercises();

    if (!isExerciseCompleted(name)) {
      completed.add(name);
    }
    _prefs.setStringList(_COMPLETED_EXERCISES, completed);
    notifyListeners();
  }

  List<String> getCompletedExercises() {
    return _prefs.getStringList(_COMPLETED_EXERCISES) ?? [];
  }

  bool isExerciseCompleted(String name) {
    return getCompletedExercises().contains(name);
  }

  void incrementShareCount() {
    int newValue = this.getShareCount() + 1;
    _prefs.setInt(_SHARE_COUNT, newValue);
  }

  int getShareCount() {
    return _prefs.getInt(_SHARE_COUNT) ?? 0;
  }

  void clearCompletedExercises() {
    _prefs.setInt(_SHARE_COUNT, 0);
    _prefs.setStringList(_COMPLETED_EXERCISES, []);
    notifyListeners();
  }

  void setRssContent(String body) {
    _prefs.setString(_RSS_CONTENT, body);
    notifyListeners();
  }

  String getRssContent() {
    return _prefs.getString(_RSS_CONTENT) ?? "";
  }
}
