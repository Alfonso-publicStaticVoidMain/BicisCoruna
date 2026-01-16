import 'package:biciscoruna/error/error_sink.dart';
import 'package:biciscoruna/localization/language.dart';
import 'package:biciscoruna/localization/localization_viewmodel.dart';
import 'package:biciscoruna/models/station.dart';
import 'package:biciscoruna/models/station_info.dart';
import 'package:biciscoruna/models/station_status.dart';
import 'package:biciscoruna/viewmodel/station_view_state.dart';
import 'package:biciscoruna/viewmodel/station_viewmodel.dart';

import 'console_log.dart';
import 'fake_fav_repository.dart';
import 'fake_lang_repository.dart';
import 'fake_station_repository.dart';

Station stationBuilder({
    required int id,
    required String name,
    required int capacity,
    required int bikesAvailable
}) => Station(
    info: StationInfo(
        stationId: id.toString(),
        name: name,
        lat: 0,
        lon: 0,
        capacity: capacity,
        isChargingStation: true
    ),
    status: StationStatus(
        stationId: id.toString(),
        bikesAvailable: bikesAvailable,
        docksAvailable: capacity - bikesAvailable,
        docksDisabled: 0,
        lastReported: DateTime.now(),
        isInstalled: true,
        isRenting: true,
        isReturning: true,
        vehicleTypesAvailable: []
    )
);

StationViewModel fakeStationViewModelBuilder({
    ErrorSink? errorSink,
    List<Station> stations = const [],
    Set<String> favourites = const {},
    String searchQuery = "",
    bool showOnlyFavourites = false,
    String expandedStationId = "0",
    bool isLoading = false,
    String error = ""
}) => StationViewModel(
    FakeStationRepository(stations),
    FakeFavRepository(favourites),
    errorSink ?? ConsoleLog(),
    StationViewState(
        stations: stations,
        favourites: favourites,
        searchQuery: searchQuery,
        showOnlyFavourites: showOnlyFavourites,
        expandedStationId: expandedStationId,
        isLoading: isLoading
    )
);

LocalizationViewModel fakeLangViewModelBuilder(Language lang, {ErrorSink? errorSink}) =>
    LocalizationViewModel(lang, FakeLangRepository(lang), errorSink ?? ConsoleLog());

Map<String, dynamic> infoJsonBuilder(int id, String name) =>
    {
        'station_id': id.toString(),
        'name': name,
        'lat': 0.0,
        'lon': 0.0,
        'capacity': 10,
        'is_charging_station': false
    };

Map<String, dynamic> statusJsonBuilder(int id) =>
    {
        'station_id': id.toString(),
        'num_bikes_available': 3,
        'num_docks_available': 7,
        'num_docks_disabled': 0,
        'last_reported': 1,
        'is_installed': true,
        'is_renting': true,
        'is_returning': true,
        'vehicle_types_available': []
    };
