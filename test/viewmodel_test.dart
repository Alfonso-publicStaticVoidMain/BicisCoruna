import 'package:flutter_test/flutter_test.dart';
import 'test_utils/factories.dart';

Future<void> main() async {

    final s0 = stationBuilder(id: 0, name: "ABC", capacity: 10, bikesAvailable: 5);
    final s1 = stationBuilder(id: 1, name: "CDE", capacity: 20, bikesAvailable: 5);
    final s2 = stationBuilder(id: 2, name: "XYZ", capacity: 15, bikesAvailable: 10);
    final s3 = stationBuilder(id: 3, name: "AB", capacity: 1, bikesAvailable: 1);

    final fakeStations = [s0, s1, s2, s3];
    final favIds0_1 = {"0", "1"};

    group("Filtering", () {
        test("Filter by favs", () {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
                showOnlyFavourites: true
            );
            expect(vm.filteredStations, [s0, s1]);
        });

        test("Filter by query", () {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
                showOnlyFavourites: false,
                searchQuery: "AB"
            );
            expect(vm.filteredStations, [s0, s3]);
        });

        test("Filter by query and favs", () {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
                showOnlyFavourites: true,
                searchQuery: "AB"
            );
            expect(vm.filteredStations, [s0]);
        });

        test("Filter by query and favs 2: Electric Boogaloo", () {
            final vm = fakeStationViewModelBuilder(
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
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
            );
            await vm.toggleFavourite("3");
            expect(vm.state.favourites, {"0", "1", "3"});
        });

        test("Toggle fav 2 times", () async {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
            );
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            expect(vm.state.favourites, {"0", "1"});
        });

        test("Toggle fav 3 times", () async {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
            );
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            await vm.toggleFavourite("2");
            expect(vm.state.favourites, {"0", "1", "2"});
        });

        test("Toggle fav 4 times", () async {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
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
                favourites: favIds0_1,
            );
            await vm.toggleFavourite("1");
            expect(vm.state.favourites, {"0"});
        });

        test("Toggle and un-toggle fav", () async {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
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
                favourites: favIds0_1,
                expandedStationId: "0"
            );
            vm.toggleExpanded("1");
            expect("1", vm.state.expandedStationId);
        });

        test("Toggle expanded sets the expanded id to \"\" when it was the same", () {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
                expandedStationId: "0"
            );
            vm.toggleExpanded("0");
            expect("", vm.state.expandedStationId);
        });

        test("Toggle show only favs sets expanded id to \"\". Yes, this is intended behaviour", () {
            final vm = fakeStationViewModelBuilder(
                stations: fakeStations,
                favourites: favIds0_1,
                expandedStationId: "0"
            );
            vm.toggleOnlyFavourites();
            expect(true, vm.state.showOnlyFavourites);
            expect("", vm.state.expandedStationId);
        });

        test("Set search query sets expanded id to \"\". Yes, this is intended behaviour", () {
            final vm = fakeStationViewModelBuilder(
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
