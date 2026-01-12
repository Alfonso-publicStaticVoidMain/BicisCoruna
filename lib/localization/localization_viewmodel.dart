import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'lang_key.dart';
import 'language.dart';
import 'translations.dart';

class LocalizationViewModel extends ChangeNotifier {
    Language _language;

    /// Private canonical constructor.
    LocalizationViewModel._(this._language);

    /// Public getter of the [_language] attribute.
    Language get language => _language;

    /// Default language (english).
    static const Language _default = Language.en;

    /// Creates a new view model with the default language, initializes it to load the one stored in the local file,
    /// then returns it.
    static Future<LocalizationViewModel> init() async {
        final lvm = LocalizationViewModel._(_default);
        await lvm._loadLanguage();
        return lvm;
    }

    /// Updates the language if the new one is different, then saves it to the local file and notifies listeners.
    Future<void> setLanguage(Language newLanguage) async {
        if (_language == newLanguage) return;
        await _saveLanguage(newLanguage);
        _language = newLanguage;
        notifyListeners();
    }

    /// Translates a language key to the current language of the viewmodel.
    String t(LangKey key) => Translations.values[_language]?[key] ?? key.name;

    /// Gets the expected location of the preferred language file.
    Future<File> _localizationFile() async {
        final Directory dir = await getApplicationDocumentsDirectory();
        return File('${dir.path}/language.txt');
    }

    /// Loads the language stored in the local file and sets it. If the file doesn't exist, creates one containing the
    /// [_default] language's code.
    Future<void> _loadLanguage() async {
        final File file = await _localizationFile();
        if (!await file.exists()) {
            File newFile = await file.create(recursive: true);
            await newFile.writeAsString(_default.name);
            return;
        }
        setLanguage(Language.fromString(await file.readAsString()));
    }

    /// Saves the current language's code on the local file, overwriting the previous contents.
    Future<void> _saveLanguage(Language lang) async {
        final File file = await _localizationFile();
        await file.writeAsString(lang.name);
    }
}
