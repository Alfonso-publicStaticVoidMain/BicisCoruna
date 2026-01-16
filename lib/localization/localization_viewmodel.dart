import 'package:biciscoruna/error/error_sink.dart';
import 'package:biciscoruna/repository/lang_repository.dart';
import 'package:flutter/material.dart';
import 'lang_key.dart';
import 'language.dart';
import 'translations.dart';

class LocalizationViewModel extends ChangeNotifier {
    Language _language;
    Language get language => _language;

    final LangRepository langRepository;
    final ErrorSink errorSink;

    /// Default language (english).
    static const Language _default = Language.en;

    /// Private canonical constructor that also adds the [notifyListeners] method to the [errorSink]'s listeners.
    LocalizationViewModel._(this._language, this.langRepository, this.errorSink) {
        errorSink.addListener(notifyListeners);
    }

    @visibleForTesting
    LocalizationViewModel(this._language, this.langRepository, this.errorSink) {
        errorSink.addListener(notifyListeners);
    }

    /// Creates a new view model with the default language, initializes it to load the one stored in the local file,
    /// then returns it.
    static Future<LocalizationViewModel> init(LangRepository langRepository, ErrorSink errorSink) async {
        final lvm = LocalizationViewModel._(_default, langRepository, errorSink);
        await lvm._loadLanguage();
        return lvm;
    }

    /// Updates the language if the new one is different, then saves it to the local file and notifies listeners.
    Future<void> setLanguage(Language newLanguage) async {
        if (_language == newLanguage) return;
        try {
            await langRepository.saveLanguage(newLanguage);
            _language = newLanguage;
            notifyListeners();
        } catch (obj, stackTrace) {
            errorSink.reportError(
                message: "Error saving the current language: ${obj.toString()}",
                cause: obj,
                stackTrace: stackTrace
            );
        }
    }

    /// Translates a language key to the current language of the viewmodel.
    String t(LangKey key) => Translations.values[_language]?[key] ?? key.name;

    /// Loads the language stored in the local file and sets it. If the file doesn't exist, creates one containing the
    /// [_default] language's code.
    Future<void> _loadLanguage() async {
        try {
            final Language lang = await langRepository.getLanguage() ?? _default;
            setLanguage(lang);
        } catch (obj, stackTrace) {
            errorSink.reportError(
                message: "Error loading language: ${obj.toString()}",
                cause: obj,
                stackTrace: stackTrace
            );
        }
    }

    /// Same as [_loadLanguage], but visible for testing.
    @visibleForTesting
    Future<void> loadLanguage() async => _loadLanguage();

}
