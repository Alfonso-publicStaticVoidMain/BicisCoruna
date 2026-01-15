import 'package:biciscoruna/localization/lang_key.dart';
import 'package:biciscoruna/localization/language.dart';
import '../error/error_sink.dart';

class Translations {
    static const Map<Language, Map<LangKey, String>> values = {
        Language.en : {
            LangKey.appName : "Bike Stations",
            LangKey.docksDisabled : "disabled docks",
            LangKey.docksAvailable : "available docks",
            LangKey.searchStations : "Search stations...",
            LangKey.vehicle : "vehicle",
            LangKey.vehicles : "vehicles",
            LangKey.vehiclesAvailable : "available vehicles",
            LangKey.lastUpdated : "Last updated",
            LangKey.selectLanguage : "Select language",
            LangKey.copyError : "Copy the error",
            LangKey.errorCopied : "Error copied to clipboard",
            LangKey.dismiss : "Dismiss",
            LangKey.english : "English",
            LangKey.spanish : "Spanish",
            LangKey.galician : "Galician"
        },

        Language.sp : {
            LangKey.appName : "Estaciones de Bici",
            LangKey.docksDisabled : "puertos deshabilitados",
            LangKey.docksAvailable : "puertos disponibles",
            LangKey.searchStations : "Buscar estaciones...",
            LangKey.vehicle : "vehículo",
            LangKey.vehicles : "vehículos",
            LangKey.vehiclesAvailable : "vehículos disponibles",
            LangKey.lastUpdated : "Actualizado",
            LangKey.selectLanguage : "Escoge un idioma",
            LangKey.copyError : "Copia el erro al portapapeles",
            LangKey.errorCopied : "Error copiado al portapapeles",
            LangKey.dismiss : "Descartar",
            LangKey.english : "Inglés",
            LangKey.spanish : "Español",
            LangKey.galician : "Gallego"
        },

        Language.gal : {
            LangKey.appName : "Estacións de Bici",
            LangKey.docksDisabled : "portos deshabilitados",
            LangKey.docksAvailable : "portos dispoñíbeis",
            LangKey.searchStations : "Buscar estacións...",
            LangKey.vehicle : "vehículo",
            LangKey.vehicles : "vehículos",
            LangKey.vehiclesAvailable : "vehículos dispoñíbeis",
            LangKey.lastUpdated : "Actualizado",
            LangKey.selectLanguage : "Escolle un idioma",
            LangKey.copyError : "Copia o erro ó portapapeis",
            LangKey.errorCopied : "Erro copiado ó portapapeis",
            LangKey.dismiss : "Descartar",
            LangKey.english : "Inglés",
            LangKey.spanish : "Español",
            LangKey.galician : "Galego"
        }
    };

    /// Validates that every [Language] has a translation for every [LangKey]. Reports to the given [ErrorSink] the
    /// pairs that don't.
    static void validateTranslations(ErrorSink errorSink) {
        final String missingPairs =
            Translations.values.keys
                .expand((lang) =>
                    LangKey.values
                        .where((key) => Translations.values[lang]?[key] == null)
                        .map((key) => (lang, key))
            )
            .map((tuple) => "${tuple.$2.name} (${tuple.$1.name})")
            .join("\n");

        if (missingPairs.isNotEmpty) {
            errorSink.reportError(message: "Some keys are missing translations: \n$missingPairs");
        }
    }
}