import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'lang_key.dart';
import 'language.dart';
import 'translations.dart';

class LocalizationViewModel extends ChangeNotifier {
    Language _language = Language.en;

    LocalizationViewModel();

    Language get language => _language;

    Future<void> setLanguage(Language newLanguage) async {
        if (_language == newLanguage) return;
        _language = newLanguage;
        await _saveLanguage(newLanguage);
        notifyListeners();
    }

    String t(LangKey key) => Translations.values[_language]?[key] ?? key.name;

    Future<File> _localizationFile() async {
        final Directory dir = await getApplicationDocumentsDirectory();
        return File('${dir.path}/language.txt');
    }

    Future<void> loadLanguage() async {
        final File file = await _localizationFile();
        String langCode;
        if (!await file.exists()) {
            langCode = await rootBundle.loadString('assets/localization/default_language.txt');
        }
        langCode = await file.readAsString();
        setLanguage(Language.fromString(langCode));
    }

    Future<void> _saveLanguage(Language lang) async {
        final File file = await _localizationFile();
        await file.writeAsString(lang.name);
    }
}
