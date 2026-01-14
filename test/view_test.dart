import 'package:biciscoruna/localization/language.dart';
import 'package:biciscoruna/view/station_list_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'test_utils/factories.dart';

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

}