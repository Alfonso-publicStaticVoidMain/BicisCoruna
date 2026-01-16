import 'package:biciscoruna/error/error_notifier.dart';
import 'package:biciscoruna/localization/language.dart';
import 'package:biciscoruna/localization/localization_viewmodel.dart';
import 'package:biciscoruna/repository/station_repository.dart';
import 'package:biciscoruna/viewmodel/station_view_state.dart';
import 'package:biciscoruna/viewmodel/station_viewmodel.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_utils/failed_api_client.dart';
import 'test_utils/failed_fav_repository.dart';
import 'test_utils/failed_lang_repository.dart';
import 'test_utils/failed_station_repository.dart';
import 'test_utils/fake_fav_repository.dart';

Future<void> main() async {

    group("Testing throwing repositories", () {

        final realErrorSink = ErrorNotifier();

        final lvm = LocalizationViewModel(
            Language.en,
            FailedLangRepository("This Language repository was meant to fail"),
            realErrorSink
        );

        final svm = StationViewModel(
            FailedStationRepository("This Station repository was meant to fail"),
            FailedFavRepository("This Favs repository was meant to fail"),
            realErrorSink,
            StationViewState.initial()
        );

        test("Loading stations from a failing repo registers the error", () async {
            await svm.loadStations();
            expect(
                "Error loading stations: Exception: This Station repository was meant to fail",
                realErrorSink.getLastError()?.message
            );
        });

        test("Loading favourites from a failing repo registers the error", () async {
            await svm.loadFavourites();
            expect(
                "Error loading favourites: Exception: This Favs repository was meant to fail",
                realErrorSink.getLastError()?.message
            );
        });

        test("Loading language from a failing repo registers the error", () async {
            await lvm.loadLanguage();
            expect(
                "Error loading language: Exception: This Language repository was meant to fail",
                realErrorSink.getLastError()?.message
            );
        });

    });

    group("Testing throwing API", () {
        final realErrorSink = ErrorNotifier();

        final svm = StationViewModel(
            StationRepository(FailedApiClient("This API was meant to fail")),
            FakeFavRepository({}),
            realErrorSink,
            StationViewState.initial()
        );

        test("Calling a failing API registers the error", () async {
            await svm.loadStations();
            expect(
                "Error loading stations: Exception: This API was meant to fail",
                realErrorSink.getLastError()?.message
            );
        });

    });

}