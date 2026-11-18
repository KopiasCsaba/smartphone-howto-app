import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPrefs extends ChangeNotifier {
  static final AppPrefs _singleton = AppPrefs._internal();

  factory AppPrefs() {
    return _singleton;
  }

  AppPrefs._internal();

  static const _completedExercises = "completed_exercises";
  static const _shareCount = "share_count";
  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  void setExerciseCompleted(String name) {
    List<String> completed = getCompletedExercises();

    if (!isExerciseCompleted(name)) {
      completed.add(name);
    }
    _prefs.setStringList(_completedExercises, completed);
    notifyListeners();
  }

  List<String> getCompletedExercises() {
    return _prefs.getStringList(_completedExercises) ?? [];
  }

  bool isExerciseCompleted(String name) {
    return getCompletedExercises().contains(name);
  }

  void incrementShareCount() {
    int newValue = getShareCount() + 1;
    _prefs.setInt(_shareCount, newValue);
  }

  int getShareCount() {
    return _prefs.getInt(_shareCount) ?? 0;
  }

  void clearCompletedExercises() {
    _prefs.setInt(_shareCount, 0);
    _prefs.setStringList(_completedExercises, []);
    notifyListeners();
  }
}
