import 'package:biciscoruna/localization/lang_key.dart';
import 'package:flutter/material.dart';

import '../localization/language.dart';
import '../localization/localization_viewmodel.dart';

class LanguageSelectorButton extends StatelessWidget {
    final LocalizationViewModel lang;

    const LanguageSelectorButton({super.key, required this.lang});

    @override
    Widget build(BuildContext context) {
        return TextButton(
            onPressed: () {
                showDialog(
                    context: context,
                    builder: (_) => LanguageSelectorDialog(lang: lang),
                );
            },
            child: Text(
                lang.language.name.toUpperCase(),
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                ),
            ),
        );
    }
}

class LanguageSelectorDialog extends StatelessWidget {
    final LocalizationViewModel lang;

    const LanguageSelectorDialog({
        super.key,
        required this.lang,
    });

    @override
    Widget build(BuildContext context) {
        return AlertDialog(
            title: Text(lang.t(LangKey.selectLanguage)),
            content: RadioGroup<Language>(
                groupValue: lang.language,
                onChanged: (Language? value) {
                    if (value != null) {
                        lang.setLanguage(value);
                        Navigator.of(context).pop();
                    }
                },
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: Language.values.map((language) => RadioListTile<Language>(
                        value: language,
                        title: Text(lang.t(language.langKey))
                    )).toList(),
                ),
            ),
        );
    }
}


