
import 'package:flutter_test/flutter_test.dart';
import 'package:biciscoruna/models/station.dart';
import 'package:biciscoruna/models/station_info.dart';
import 'package:biciscoruna/models/station_status.dart';
import 'package:biciscoruna/repository/api_client.dart';
import 'package:biciscoruna/viewmodel/station_viewmodel.dart';

import 'FakeRepository.dart';

Future<void> main() async {

    StationViewModel vm = await StationViewModel.init(FakeRepository(ApiClient()));


    group("Favoritos", () {
        test("Favoritos 1", () {
            // expect(
            //
            // );
        });
    });

}
