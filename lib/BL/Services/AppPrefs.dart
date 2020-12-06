import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPrefs extends ChangeNotifier {
  static final AppPrefs _singleton = AppPrefs._internal();

  factory AppPrefs() {
    return _singleton;
  }

  AppPrefs._internal();

  static const _COMPLETED_EXERCISES = "completed_exercises";
  SharedPreferences _prefs;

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

  void clearCompletedExercises() {
    _prefs.setStringList(_COMPLETED_EXERCISES, []);
    notifyListeners();
  }
}
