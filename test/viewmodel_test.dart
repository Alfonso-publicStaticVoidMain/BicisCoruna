import 'package:biciscoruna/models/station.dart';
import 'package:biciscoruna/models/station_info.dart';
import 'package:biciscoruna/models/station_status.dart';
import 'package:biciscoruna/viewmodel/station_view_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:biciscoruna/viewmodel/station_viewmodel.dart';

import 'test_utils/console_log.dart';
import 'test_utils/fake_fav_repository.dart';
import 'test_utils/fake_repository.dart';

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

StationViewModel fakeViewModelBuilder({
    List<Station> stations = const [],
    Set<String> favourites = const <String>{},
    String searchQuery = "",
    bool showOnlyFavourites = false,
    String expandedStationId = "0",
    bool isLoading = false,
    String error = ""
}) => StationViewModel(
    FakeRepository(stations),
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

Future<void> main() async {

    Station s0 = stationBuilder(id: 0, name: "ABC", capacity: 10, bikesAvailable: 5);
    Station s1 = stationBuilder(id: 1, name: "CDE", capacity: 20, bikesAvailable: 5);
    Station s2 = stationBuilder(id: 2, name: "XYZ", capacity: 15, bikesAvailable: 10);
    Station s3 = stationBuilder(id: 3, name: "AB", capacity: 1, bikesAvailable: 1);

    List<Station> fakeStations = [s0, s1, s2, s3];
    Set<String> favIds0_1 = {"0", "1"};

    group("Filtering", () {
        test("Filter by favs", () {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
                showOnlyFavourites: true
            );
            expect(vm.filteredStations, [s0, s1]);
        });

        test("Filter by query", () {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
                showOnlyFavourites: false,
                searchQuery: "AB"
            );
            expect(vm.filteredStations, [s0, s3]);
        });

        test("Filter by query and favs", () {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
                showOnlyFavourites: true,
                searchQuery: "AB"
            );
            expect(vm.filteredStations, [s0]);
        });

        test("Filter by query and favs 2: Electric Boogaloo", () {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
                showOnlyFavourites: true,
                searchQuery: "C"
            );
            expect(vm.filteredStations, [s0, s1]);
        });
    });

    group("Toggle fav", () {
        test("Toggle fav", () async {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
            );
            await vm.toggleFavourite("3");
            expect(vm.state.favourites, <String>{"0", "1", "3"});
        });

        test("Toggle fav 2 times", () async {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
            );
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            expect(vm.state.favourites, <String>{"0", "1"});
        });

        test("Toggle fav 3 times", () async {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
            );
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            expect(vm.state.favourites, <String>{"0", "1", "2"});
        });

        test("Toggle fav 4 times", () async {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
            );
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            expect(vm.state.favourites, <String>{"0", "1"});
        });

        test("Un-toggle fav", () async {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
            );
            await vm.toggleFavourite("1");
            expect(vm.state.favourites, <String>{"0"});
        });

        test("Toggle and un-toggle fav", () async {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
            );
            await vm.toggleFavourite("1");
            await vm.toggleFavourite("2");
            expect(vm.state.favourites, <String>{"0", "2"});
        });
    });

    group("Expanded id", () {
        test("Toggle expanded sets the expanded id when it was different", () {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
                expandedStationId: "0"
            );
            vm.toggleExpanded("1");
            expect("1", vm.state.expandedStationId);
        });

        test("Toggle expanded sets the expanded id to \"\" when it was the same", () {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
                expandedStationId: "0"
            );
            vm.toggleExpanded("0");
            expect("", vm.state.expandedStationId);
        });

        test("Toggle show only favs sets expanded id to \"\". Yes, this is intended behaviour", () {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
                expandedStationId: "0"
            );
            vm.toggleOnlyFavourites();
            expect(true, vm.state.showOnlyFavourites);
            expect("", vm.state.expandedStationId);
        });

        test("Set search query sets expanded id to \"\". Yes, this is intended behaviour", () {
            StationViewModel vm = fakeViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
                expandedStationId: "0"
            );
            vm.setSearchQueryOnlyForTesting("a");
            expect("a", vm.state.searchQuery);
            expect("", vm.state.expandedStationId);
        });

    });

}
