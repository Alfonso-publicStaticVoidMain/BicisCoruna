import 'lang_key.dart';

enum Language {
    en(LangKey.english),
    sp(LangKey.spanish),
    gal(LangKey.galician);

    /// [LangKey] representing this language's name.
    final LangKey langKey;

    const Language(this.langKey);

    /// Gives the language whose name is the same as the given String. 'en' -> [Language.en], etc.
    factory Language.fromString(String s) {
        String actualName = s.trim().toLowerCase();
        return Language.values
            .firstWhere(
                (lang) => lang.name == actualName,
                orElse: () => throw Exception("Unsupported language $s")
            );
    }

}