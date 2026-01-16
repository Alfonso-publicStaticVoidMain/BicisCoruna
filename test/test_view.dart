import 'package:biciscoruna/error/error_notifier.dart';
import 'package:biciscoruna/error/error_sink.dart';
import 'package:biciscoruna/localization/language.dart';
import 'package:biciscoruna/view/error_box.dart';
import 'package:biciscoruna/view/station_list_view.dart';
import 'package:biciscoruna/viewmodel/station_view_state.dart';
import 'package:biciscoruna/viewmodel/station_viewmodel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'test_utils/factories.dart';
import 'test_utils/failed_station_repository.dart';
import 'test_utils/fake_fav_repository.dart';

Future<void> main() async {

    group("View usage flow test", () {
        final s0 = stationBuilder(id: 0, name: "ABC", capacity: 10, bikesAvailable: 5);
        final s1 = stationBuilder(id: 1, name: "CDE", capacity: 20, bikesAvailable: 5);
        final s2 = stationBuilder(id: 2, name: "XYZ", capacity: 15, bikesAvailable: 10);
        final s3 = stationBuilder(id: 3, name: "AB", capacity: 1, bikesAvailable: 1);

        final fakeStations = [s0, s1, s2, s3];

        final svm = fakeStationViewModelBuilder(stations: fakeStations);
        final lvm = fakeLangViewModelBuilder(Language.en);

        testWidgets("User can search and favourite a station", (tester) async {
            await tester.pumpWidget(MaterialApp(home: StationListView(vm: svm, lang: lvm)));
            await tester.pumpAndSettle();

            // User types 'AB' on the search TextField
            await tester.enterText(find.byType(TextField), 'AB');

            // Wait until the app starts filtering (350 ms)
            await tester.pump(const Duration(milliseconds: 400));

            // Station s0, with name 'ABC', should be found
            expect(find.byKey(const Key('fav-0')), findsOneWidget);

            // Station s1, with name 'XYZ', should not be found, as it doesn't satisfy the query
            expect(find.byKey(const Key('fav-1')), findsNothing);

            // Station s2, with name 'XYZ', should not be found, as it doesn't satisfy the query
            expect(find.byKey(const Key('fav-2')), findsNothing);

            // Station s3, with name 'AB', should be found
            expect(find.byKey(const Key('fav-3')), findsOneWidget);

            // User taps fav button to make s0 a favourite
            await tester.tap(find.byKey(const Key('fav-0')));
            await tester.pump();

            // Now the viewmodel should reflect the change
            expect({"0"}, svm.state.favourites);

            // User taps the button to only show favourites
            await tester.tap(find.byKey(const Key('showOnlyFavourites')));
            await tester.pump();

            // Station s0 should still be found
            expect(find.byKey(const Key('fav-0')), findsOneWidget);

            // Station s3 should no longer be found, since it's not a favourite despite satisfying the query
            expect(find.byKey(const Key('fav-3')), findsNothing);

            // Station s1 should still be missing
            expect(find.byKey(const Key('fav-1')), findsNothing);

            // Station s2 should still be missing
            expect(find.byKey(const Key('fav-2')), findsNothing);

        });

    });

    group("Loading and Error state is properly represented", () {

        final lvm = fakeLangViewModelBuilder(Language.en);

        testWidgets("Loading icon appears", (tester) async {
            final svm = fakeStationViewModelBuilder(isLoading: true);

            await tester.pumpWidget(MaterialApp(home: StationListView(vm: svm, lang: lvm)));
            await tester.pump();

            expect(find.byType(CircularProgressIndicator), findsOneWidget);

        });

        testWidgets("ErrorBox appears", (tester) async {
            ErrorSink realErrorSink = ErrorNotifier();

            final svm = StationViewModel(
                FailedStationRepository("This repository was meant to fail",),
                FakeFavRepository({}),
                realErrorSink,
                StationViewState.initial()
            );

            svm.loadStations();

            await tester.pumpWidget(MaterialApp(home: StationListView(vm: svm, lang: lvm)));
            await tester.pump();

            expect(find.byType(ErrorBox), findsOneWidget);

        });

    });

    group("Language testing", () {

        testWidgets("User can change the application language", (tester) async {
            final lvm = fakeLangViewModelBuilder(Language.en);
            final svm = fakeStationViewModelBuilder();

            await tester.pumpWidget(MaterialApp(home: StationListView(vm: svm, lang: lvm)));
            await tester.pumpAndSettle();

            // Initial language should be English
            expect(lvm.language, Language.en);
            expect(find.text(Language.en.name.toUpperCase()), findsOneWidget);

            // Open language selector dialog
            await tester.tap(find.text(Language.en.name.toUpperCase()));
            await tester.pumpAndSettle();

            // Dialog should be visible
            expect(find.byType(AlertDialog), findsOneWidget);

            // Select a different language (Spanish)
            await tester.tap(find.text(lvm.t(Language.sp.langKey)));
            await tester.pumpAndSettle();

            // Language should now be Spanish
            expect(lvm.language, Language.sp);

            // App bar button text should update accordingly
            expect(find.text(Language.sp.name.toUpperCase()), findsOneWidget);

        });

    });

}