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
    ConsoleLog(),
    StationViewState(
        stations: stations,
        favourites: favourites,
        searchQuery: searchQuery,
        showOnlyFavourites: showOnlyFavourites,
        expandedStationId: expandedStationId,
        isLoading: isLoading
    )
);

LocalizationViewModel fakeLangViewModelBuilder(Language lang) =>
    LocalizationViewModel(lang, FakeLangRepository(lang), ConsoleLog());
