import 'lang_key.dart';

enum Language {
    en(LangKey.english),
    sp(LangKey.spanish),
    gal(LangKey.galician);

    final LangKey langKey;

    const Language(this.langKey);

    factory Language.fromString(String s) =>
        switch (s.trim().toLowerCase()) {
            "en" => en,
            "sp" => sp,
            "gal" => gal,
            _ => throw Exception("Unsupported language")
        };

}