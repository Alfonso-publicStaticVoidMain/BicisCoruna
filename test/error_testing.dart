import 'package:biciscoruna/error/error_notifier.dart';
import 'package:biciscoruna/error/error_sink.dart';
import 'package:biciscoruna/localization/language.dart';
import 'package:biciscoruna/repository/https_api_client.dart';
import 'package:biciscoruna/viewmodel/station_view_state.dart';
import 'package:biciscoruna/viewmodel/station_viewmodel.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_utils/console_log.dart';
import 'test_utils/factories.dart';
import 'test_utils/failed_station_repository.dart';
import 'test_utils/fake_fav_repository.dart';

Future<void> main() async {
    final consoleLogging = ConsoleLog();
    final lvm = fakeLangViewModelBuilder(Language.en);
    final svm = StationViewModel(
        FailedStationRepository(
            "This repository was meant to fail",
            HttpApiClient(),
            consoleLogging
        ),
        FakeFavRepository({}),
        consoleLogging,
        StationViewState.initial()
    );

}