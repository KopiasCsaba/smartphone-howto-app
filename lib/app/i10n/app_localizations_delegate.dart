import 'package:material_ui/material_ui.dart';

import 'vocabulary.dart';
import 'vocabulary_en.dart';

class AppLocalizationsDelegate extends LocalizationsDelegate<Vocabulary> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en'].contains(locale.languageCode);

  @override
  Future<Vocabulary> load(Locale locale) => _load(locale);

  static Future<Vocabulary> _load(Locale locale) async {
    switch (locale.languageCode) {
      case 'en':
        return VocabularyEn();

      default:
        return VocabularyEn();
    }
  }

  @override
  bool shouldReload(LocalizationsDelegate<Vocabulary> old) => false;
}
