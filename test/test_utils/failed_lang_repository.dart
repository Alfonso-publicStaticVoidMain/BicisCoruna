import 'package:biciscoruna/localization/language.dart';
import 'package:biciscoruna/repository/lang_repository.dart';

class FailedLangRepository extends LangRepository {
    final String message;

    FailedLangRepository(this.message) : super("");

    @override
    Future<Language?> getLanguage() async => throw Exception(message);

    @override
    Future<void> saveLanguage(Language lang) async { }

}
