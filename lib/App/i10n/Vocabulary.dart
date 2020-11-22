import 'package:flutter/material.dart';

abstract class Vocabulary {
  static Vocabulary of(BuildContext context) {
    return Localizations.of<Vocabulary>(context, Vocabulary);
  }

  String key(TranslationKey k) {
    return k(this);
  }

  /// Welcome screen
  String get welcomeTitle;

  String get welcomeContentTitle;

  String get welcomeContent;

  String get exerciseButton;

  String get openCourse;

  /// Exercise screen
  String get exerciseTitle;

  String get exerciseContentTitle;

  String get exerciseContent;

  String get excerciseOpen;

  String get exercise1Heading;

  String get exercise1p1;

  String get exercise1p2;

  String get exercise1p3;

  String get exercise1p4;

  String get exercise2Heading;

  String get exercise3Heading;

  String get exercise4Heading;

  String get exercise5Heading;

  String get exercise6Heading;

  String get exercise7Heading;

  String get exercise8Heading;

  String get exercise9Heading;

  String get exercise10Heading;
}

Vocabulary T(BuildContext ctx) {
  return Vocabulary.of(ctx);
}

typedef String TranslationKey(Vocabulary v);
// typedef x Map<String, dynamic>;
