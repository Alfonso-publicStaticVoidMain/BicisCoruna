import 'package:biciscoruna/localization/language.dart';
import 'package:biciscoruna/repository/lang_repository.dart';

class FakeLangRepository extends LangRepository {
    final Language lang;

    FakeLangRepository(this.lang) : super("");

    @override
    Future<Language?> getLanguage() async => lang;

    @override
    Future<void> saveLanguage(Language lang) async { }
}