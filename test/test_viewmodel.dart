import 'package:biciscoruna/repository/station_repository.dart';
import 'package:biciscoruna/viewmodel/station_viewmodel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'test_utils/console_log.dart';
import 'test_utils/factories.dart';
import 'test_utils/fake_api_client.dart';
import 'test_utils/fake_fav_repository.dart';

Future<void> main() async {

    final s0 = stationBuilder(id: 0, name: "ABC", capacity: 10, bikesAvailable: 5);
    final s1 = stationBuilder(id: 1, name: "CDE", capacity: 20, bikesAvailable: 5);
    final s2 = stationBuilder(id: 2, name: "XYZ", capacity: 15, bikesAvailable: 10);
    final s3 = stationBuilder(id: 3, name: "AB", capacity: 1, bikesAvailable: 1);

    final fakeStations = [s0, s1, s2, s3];
    final favIds01 = {"0", "1"};

    group("Data loading", () {
        final endpointMapper = {
            'station_information' : {
                'data': {
                    'stations': [
                        infoJsonBuilder(1, 'A'),
                        infoJsonBuilder(2, 'B'),
                        infoJsonBuilder(3, 'C'),
                        infoJsonBuilder(4, 'D'),
                        infoJsonBuilder(5, 'E')
                    ]
                }
            },

            'station_status' : {
                'data': {
                    'stations': [
                        statusJsonBuilder(1),
                        statusJsonBuilder(2),
                        statusJsonBuilder(3),
                        statusJsonBuilder(4),
                        statusJsonBuilder(5)
                    ]
                }
            }
        };

        final fakeApiClient = FakeApiClient(endpointMapper);
        final stationRepository = StationRepository(fakeApiClient);

        test("Viewmodel loads the correct stations into its state from the API and repositories", () async {

            final vm = await StationViewModel.init(stationRepository, FakeFavRepository({}), ConsoleLog());
            expect({'1', '2', '3', '4', '5'}, vm.state.stations.map((s) => s.id).toSet());
            expect({'A', 'B', 'C', 'D', 'E'}, vm.state.stations.map((s) => s.name).toSet());

        });

        test("Viewmodel loads the correct favourites into its state from the favs repo", () async {
            final Set<String> favIds123 = {"1", "2", "3"};
            final favsRepo = FakeFavRepository(favIds123);
            final vm = await StationViewModel.init(stationRepository, FakeFavRepository({}), ConsoleLog());
            expect(favIds123, vm.state.favourites);
        });

    });

    group("Filtering", () {
        test("Filter by favs", () {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
                showOnlyFavourites: true
            );
            expect(vm.filteredStations, [s0, s1]);
        });

        test("Filter by query", () {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
                showOnlyFavourites: false,
                searchQuery: "AB"
            );
            expect(vm.filteredStations, [s0, s3]);
        });

        test("Filter by query and favs", () {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
                showOnlyFavourites: true,
                searchQuery: "AB"
            );
            expect(vm.filteredStations, [s0]);
        });

        test("Filter by query and favs 2: Electric Boogaloo", () {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
                showOnlyFavourites: true,
                searchQuery: "C"
            );
            expect(vm.filteredStations, [s0, s1]);
        });

    });

    group("Toggle fav", () {
        test("Toggle fav", () async {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
            );
            await vm.toggleFavourite("3");
            expect(vm.state.favourites, {"0", "1", "3"});
        });

        test("Toggle fav 2 times", () async {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
            );
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            expect(vm.state.favourites, {"0", "1"});
        });

        test("Toggle fav 3 times", () async {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
            );
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            expect(vm.state.favourites, {"0", "1", "2"});
        });

        test("Toggle fav 4 times", () async {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
            );
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            expect(vm.state.favourites, {"0", "1"});
        });

        test("Un-toggle fav", () async {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
            );
            await vm.toggleFavourite("1");
            expect(vm.state.favourites, {"0"});
        });

        test("Toggle and un-toggle fav", () async {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
            );
            await vm.toggleFavourite("1");
            await vm.toggleFavourite("2");
            expect(vm.state.favourites, {"0", "2"});
        });

    });

    group("Expanded id", () {
        test("Toggle expanded sets the expanded id when it was different", () {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
                expandedStationId: "0"
            );
            vm.toggleExpanded("1");
            expect("1", vm.state.expandedStationId);
        });

        test("Toggle expanded sets the expanded id to \"\" when it was the same", () {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
                expandedStationId: "0"
            );
            vm.toggleExpanded("0");
            expect("", vm.state.expandedStationId);
        });

        test("Toggle show only favs sets expanded id to \"\". Yes, this is intended behaviour", () {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
                expandedStationId: "0"
            );
            vm.toggleOnlyFavourites();
            expect(true, vm.state.showOnlyFavourites);
            expect("", vm.state.expandedStationId);
        });

        test("Set search query sets expanded id to \"\". Yes, this is intended behaviour", () {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds01,
                expandedStationId: "0"
            );
            vm.setSearchQueryOnlyForTesting("a");
            expect("a", vm.state.searchQuery);
            expect("", vm.state.expandedStationId);
        });

    });

}
