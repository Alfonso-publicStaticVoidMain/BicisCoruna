import 'package:biciscoruna/repository/https_api_client.dart';
import 'package:biciscoruna/repository/station_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_utils/console_log.dart';
import 'test_utils/fake_api_client.dart';

Future<void> main() async {

    group("Correct Station parsing", () {
        final endpointMapper = {
            'station_information' : {
                'data': {
                    'stations': [
                    {
                        'station_id': '1',
                        'name': 'A',
                        'lat': 0.0,
                        'lon': 0.0,
                        'capacity': 10,
                        'is_charging_station': false
                    },
                    {
                        'station_id': '2',
                        'name': 'B',
                        'lat': 0.0,
                        'lon': 0.0,
                        'capacity': 10,
                        'is_charging_station': false
                    }
                    ]
                }
            },

            'station_status' : {
                'data': {
                    'stations': [
                    {
                        'station_id': '1',
                        'num_bikes_available': 3,
                        'num_docks_available': 7,
                        'num_docks_disabled': 0,
                        'last_reported': 1,
                        'is_installed': true,
                        'is_renting': true,
                        'is_returning': true,
                        'vehicle_types_available': []
                    },
                    {
                        'station_id': '3',
                        'num_bikes_available': 2,
                        'num_docks_available': 8,
                        'num_docks_disabled': 0,
                        'last_reported': 1,
                        'is_installed': true,
                        'is_renting': true,
                        'is_returning': true,
                        'vehicle_types_available': []
                    }
                    ]
                }
            }
        };

        final fakeApiClient = FakeApiClient(endpointMapper);
        final stationRepository = StationRepository(fakeApiClient, ConsoleLog());

        test("Merging in the repo ignores infos without status and statuses without info", () async {
            final stations = await stationRepository.getStations();
            expect(stations.length, 1);
            expect(stations.first.id, "1");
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
