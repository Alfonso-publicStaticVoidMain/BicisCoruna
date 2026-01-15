import 'package:biciscoruna/error/error_notifier.dart';
import 'package:biciscoruna/error/error_sink.dart';
import 'package:biciscoruna/localization/language.dart';
import 'package:biciscoruna/repository/https_api_client.dart';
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

    final s0 = stationBuilder(id: 0, name: "ABC", capacity: 10, bikesAvailable: 5);
    final s1 = stationBuilder(id: 1, name: "CDE", capacity: 20, bikesAvailable: 5);
    final s2 = stationBuilder(id: 2, name: "XYZ", capacity: 15, bikesAvailable: 10);
    final s3 = stationBuilder(id: 3, name: "AB", capacity: 1, bikesAvailable: 1);

    final fakeStations = [s0, s1, s2, s3];
    final lvm = fakeLangViewModelBuilder(Language.en);

    group("View usage flow test", () {
        final svm = fakeStationViewModelBuilder(stations: fakeStations);

        testWidgets("User can search and favourite a station", (tester) async {
            await tester.pumpWidget(MaterialApp(home: StationListView(vm: svm, lang: lvm)));
            await tester.pumpAndSettle();
            await tester.enterText(find.byType(TextField), 'AB');
            await tester.pump(const Duration(milliseconds: 400));

            expect(find.byKey(const Key('fav-0')), findsOneWidget);
            expect(find.byKey(const Key('fav-2')), findsNothing);

            await tester.tap(find.byKey(const Key('fav-0')));
            await tester.pump();

            await tester.tap(find.byKey(const Key('showOnlyFavourites')));
            await tester.pump();

            expect(find.byKey(const Key('fav-0')), findsOneWidget);
        });

    });

    group("Loading and Error state is properly represented", () {

        testWidgets("Loading icon appears", (tester) async {
            final svm = fakeStationViewModelBuilder(isLoading: true);
            await tester.pumpWidget(MaterialApp(home: StationListView(vm: svm, lang: lvm)));
            await tester.pump();
            expect(find.byType(CircularProgressIndicator), findsOneWidget);
        });

        testWidgets("ErrorBox appears", (tester) async {
            ErrorSink realErrorSink = ErrorNotifier();
            final svm = StationViewModel(
                FailedStationRepository(
                    "This repository was meant to fail",
                    HttpApiClient(),
                    realErrorSink
                ),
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

}