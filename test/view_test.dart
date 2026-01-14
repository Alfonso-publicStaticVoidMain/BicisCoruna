import 'package:biciscoruna/localization/language.dart';
import 'package:biciscoruna/models/station.dart';
import 'package:biciscoruna/view/station_list_view.dart';
import 'package:biciscoruna/viewmodel/station_viewmodel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'test_utils/factories.dart';

Future<void> main() async {

    group("View flow test", () {

        final Station s0 = stationBuilder(id: 0, name: "ABC", capacity: 10, bikesAvailable: 5);
        final Station s1 = stationBuilder(id: 1, name: "CDE", capacity: 20, bikesAvailable: 5);
        final Station s2 = stationBuilder(id: 2, name: "XYZ", capacity: 15, bikesAvailable: 10);
        final Station s3 = stationBuilder(id: 3, name: "AB", capacity: 1, bikesAvailable: 1);

        final List<Station> fakeStations = [s0, s1, s2, s3];

        final StationViewModel vm = fakeViewModelBuilder(
            stations: fakeStations,
            favourites: {"0", "1"},
            showOnlyFavourites: false
        );

        final lvm = fakeLangViewModelBuilder(Language.en);

        test("User can search and favourite a station", (tester) async {
            await tester.pumpWidget(MaterialApp(home: StationListView(vm: vm, lang: lvm)));
            await tester.pumpAndSettle();
            await tester.enterText(find.byType(TextField), 'AB');
            await tester.pump(const Duration(milliseconds: 400));

            expect(find.text('ABC'), findsOneWidget);
            expect(find.text('XYZ'), findsNothing);

            await tester.tap(find.byIcon(Icons.favorite_border));
            await tester.pump();

            await tester.tap(find.byIcon(Icons.favorite));
            await tester.pump();

            expect(find.text('ABC'), findsOneWidget);
        } as Function());

    });

}