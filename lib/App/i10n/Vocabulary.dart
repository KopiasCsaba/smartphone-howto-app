import 'package:flutter/material.dart';

abstract class Vocabulary {
  static Vocabulary of(BuildContext context) {
    return Localizations.of<Vocabulary>(context, Vocabulary);
  }

  String key(TranslationKey k) {
    return k(this);
  }

  String foobar(String klara);

  String get appName;

  String get labelWelcome;

  String get labelInfo;

  String get labelSelectLanguage;
}

Vocabulary T(BuildContext ctx) {
  return Vocabulary.of(ctx);
}

typedef String TranslationKey(Vocabulary v);
// typedef x Map<String, dynamic>;
