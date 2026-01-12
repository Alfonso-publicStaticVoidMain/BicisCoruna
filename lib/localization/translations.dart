import 'package:biciscoruna/localization/lang_key.dart';
import 'package:biciscoruna/localization/language.dart';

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
            LangKey.english : "Inglés",
            LangKey.spanish : "Español",
            LangKey.galician : "Galego"
        }
    };
}