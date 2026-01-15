import 'package:biciscoruna/repository/https_api_client.dart';
import 'package:biciscoruna/repository/station_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_utils/console_log.dart';
import 'test_utils/factories.dart';
import 'test_utils/fake_api_client.dart';

Future<void> main() async {

    group("Correct Station parsing", () {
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
                        statusJsonBuilder(3),
                        statusJsonBuilder(4),
                        statusJsonBuilder(6),
                        statusJsonBuilder(7)
                    ]
                }
            }
        };

        final fakeApiClient = FakeApiClient(endpointMapper);
        final stationRepository = StationRepository(fakeApiClient, ConsoleLog());

        test("Merging in the repo ignores infos without status and statuses without info", () async {
            final stations = await stationRepository.getStations();
            expect(3, stations.length);
            expect({'A', 'C', 'D'}, stations.map((station) => station.name).toSet());
            expect({"1", "3", "4"}, stations.map((station) => station.id).toSet());
        });

        test("All stations have the same id on their StationInfo and their StationStatus", () async {
            final stations = await stationRepository.getStations();
            for (final station in stations) {
                expect(station.info.stationId, station.status.stationId);
            }
        });
    });

    group("Testing real data", () {
        final stationRepository = StationRepository(HttpApiClient(), ConsoleLog());

        test("Stations created with real data have consistent ids", () async {
            final stations = await stationRepository.getStations();
            for (final station in stations) {
                expect(station.info.stationId, station.status.stationId);
            }
        });
    });

}
