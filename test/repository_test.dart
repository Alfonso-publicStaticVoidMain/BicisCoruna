import 'package:biciscoruna/repository/station_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_utils/console_log.dart';
import 'test_utils/fake_api_client.dart';

Future<void> main() async {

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
                }
                ]
            }
        }
    };

    final fakeApiClient = FakeApiClient(endpointMapper);
    final stationRepository = StationRepository(fakeApiClient, ConsoleLog());

    group("???", () {
        test("Merging in the repo ignores stations without status", () async {
            final stations = await stationRepository.getStations();
            expect(stations.length, 1);
            expect(stations.first.id, "1");
        });
    });

    // TODO: Update ApiClient and HttpClient on google docs

}
