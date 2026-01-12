import 'package:biciscoruna/models/station.dart';
import 'package:biciscoruna/models/station_info.dart';
import 'package:biciscoruna/models/station_status.dart';
import 'package:biciscoruna/viewmodel/station_view_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:biciscoruna/viewmodel/station_viewmodel.dart';

import 'fake_repository.dart';

Station stationBuilder({
    required int id,
    required String name,
    required int capacity,
    required int bikesAvailable
}) => Station(
    info: StationInfo(stationId: id.toString(), name: name, lat: 0, lon: 0, capacity: capacity, isChargingStation: true),
    status: StationStatus(stationId: id.toString(), bikesAvailable: bikesAvailable, docksAvailable: capacity - bikesAvailable, docksDisabled: 0, lastReported: DateTime.now(), isInstalled: true, isRenting: true, isReturning: true, vehicleTypesAvailable: [])
);

StationViewModel fakeViewModelBuilder({
    List<Station> stations = const [],
    Set<String> favourites = const <String>{},
    String searchQuery = "",
    bool showOnlyFavourites = true,
    String expandedStationId = "0",
    bool isLoading = false,
    String error = ""
}) => StationViewModel(
    FakeRepository(stations),
    StationViewState(
        stations: stations,
        favourites: favourites,
        searchQuery: searchQuery,
        showOnlyFavourites: showOnlyFavourites,
        expandedStationId: expandedStationId,
        isLoading: isLoading,
        error: error
    )
);

Future<void> main() async {

    Station s0 = stationBuilder(id: 0, name: "ABC", capacity: 10, bikesAvailable: 5);
    Station s1 = stationBuilder(id: 1, name: "DEF", capacity: 20, bikesAvailable: 5);
    Station s2 = stationBuilder(id: 2, name: "XYZ", capacity: 15, bikesAvailable: 10);

    List<Station> fakeStations = [s0, s1, s2];

    StationViewModel vm = fakeViewModelBuilder(
        stations: fakeStations,
        favourites: <String>{"0", "1"},
        showOnlyFavourites: true
    );

    group("Favoritos", () {
        Station s0 = stationBuilder(id: 0, name: "ABC", capacity: 10, bikesAvailable: 5);
        Station s1 = stationBuilder(id: 1, name: "CDE", capacity: 20, bikesAvailable: 5);
        Station s2 = stationBuilder(id: 2, name: "XYZ", capacity: 15, bikesAvailable: 10);
        Station s3 = stationBuilder(id: 3, name: "AB", capacity: 1, bikesAvailable: 1);

        List<Station> fakeStations = [s0, s1, s2, s3];

        test("Filtro por favoritos", () {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: <String>{"0", "1"},
                showOnlyFavourites: true
            );
            expect(vm.filteredStations, [s0, s1]);
        });

        test("Filtro por query y favoritos", () {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: <String>{"0", "1"},
                showOnlyFavourites: true,
                searchQuery: "AB"
            );
            expect(vm.filteredStations, [s0]);
        });

        test("Filtro por query y favoritos 2: Electric Boogaloo", () {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: <String>{"0", "1"},
                showOnlyFavourites: true,
                searchQuery: "C"
            );
            expect(vm.filteredStations, [s0, s1]);
        });
    });

}
