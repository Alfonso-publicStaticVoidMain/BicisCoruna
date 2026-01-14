import 'package:biciscoruna/models/station_info.dart';
import 'package:biciscoruna/models/station_status.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> main() async {

    group("Parsing StationInfo", () {
        test("Parsing well-formed Station Info", () {
            final Map<String, dynamic> stationInfoJson = {
                'station_id' : '0',
                'name' : 'Estación ficticia',
                'lat' : 0.0,
                'lon' : 0.0,
                'address' : 'Calle A',
                'capacity' : 20,
                'is_charging_station' : true
            };

            final StationInfo info = StationInfo.fromJson(stationInfoJson);
            expect(info.stationId, '0');
            expect(info.name, 'Estación ficticia');
            expect(info.lat, 0.0);
            expect(info.lon, 0.0);
            expect(info.address, 'Calle A');
            expect(info.capacity, 20);
            expect(info.isChargingStation, true);

        });

        test("Parsing malformed Station Info", () {
            final Map<String, dynamic> stationInfoJson = {
                'station_id' : 0, // Must be a String, not an int
                'name' : 'Estación ficticia',
                'lat' : 0.0,
                'lon' : 0.0,
                'address' : 'Calle A',
                'capacity' : 20,
                'is_charging_station' : true
            };

            expect(() => StationInfo.fromJson(stationInfoJson), throwsA(anything));
        });

        test("Parsing malformed Station Info 2", () {
            final Map<String, dynamic> stationInfoJson = {
                'station_id' : '0',
                'name' : 'Estación ficticia',
                'lat' : 0.0,
                'lon' : 0.0,
                'address' : 'Calle A',
                'capacity' : 20,
                'is_charging_station' : 'true' // Must be a bool, not String
            };

            expect(() => StationInfo.fromJson(stationInfoJson), throwsA(anything));
        });
    });

    group("Parsing StationStatus", () {
        test("Parsing well-formed Station Status", () {
            final Map<String, dynamic> stationStatusJson = {
                'station_id': '0',
                'num_bikes_available': 5,
                'num_docks_available': 10,
                'num_docks_disabled': 2,
                'last_reported': 1,
                'is_installed': true,
                'is_renting': true,
                'is_returning': false,
                'vehicle_types_available': [
                {
                    'vehicle_type_id': 'bike',
                    'count': 5,
                }
                ],
            };

            final StationStatus status = StationStatus.fromJson(stationStatusJson);

            expect(status.stationId, '0');
            expect(status.bikesAvailable, 5);
            expect(status.docksAvailable, 10);
            expect(status.docksDisabled, 2);
            expect(status.isInstalled, true);
            expect(status.isRenting, true);
            expect(status.isReturning, false);
            expect(status.vehicleTypesAvailable.length, 1);
            expect(status.vehicleTypesAvailable.first.vehicleTypeId, 'bike');
            expect(status.vehicleTypesAvailable.first.count, 5);
        });

        test("Parsing malformed Station Status (wrong station_id type)", () {
            final Map<String, dynamic> stationStatusJson = {
                'station_id': 0, // must be String
                'num_bikes_available': 5,
                'num_docks_available': 10,
                'num_docks_disabled': 2,
                'last_reported': 1,
                'is_installed': true,
                'is_renting': true,
                'is_returning': false,
                'vehicle_types_available': []
            };

            expect(() => StationStatus.fromJson(stationStatusJson), throwsA(anything));
        });

        test("Parsing malformed Station Status", () {
            final Map<String, dynamic> stationStatusJson = {
                'station_id': '0',
                'num_bikes_available': 5,
                'num_docks_available': 10,
                'num_docks_disabled': 2,
                'last_reported': 'yesterday', // must be an int, not a String
                'is_installed': true,
                'is_renting': true,
                'is_returning': false,
                'vehicle_types_available': []
            };

            expect(() => StationStatus.fromJson(stationStatusJson), throwsA(anything));
        });

        test("Parsing malformed Station Status 2", () {
            final Map<String, dynamic> stationStatusJson = {
                'station_id': '0',
                'num_bikes_available': 5,
                'num_docks_available': 10,
                'num_docks_disabled': 2,
                'last_reported': 1,
                'is_installed': true,
                'is_renting': true,
                'is_returning': false,
                'vehicle_types_available': {} // Must be a List, not a Set
            };

            expect(() => StationStatus.fromJson(stationStatusJson), throwsA(anything));
        });
    });

}
