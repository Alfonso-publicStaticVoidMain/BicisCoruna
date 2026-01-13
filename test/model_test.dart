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

            final StationInfo si = StationInfo.fromJson(stationInfoJson);
            expect('0', si.stationId);
            expect('Estación ficticia', si.name);
            expect(0.0, si.lat);
            expect(0.0, si.lon);
            expect('Calle A', si.address);
            expect(20, si.capacity);
            expect(true, si.isChargingStation);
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

            final StationStatus ss = StationStatus.fromJson(stationStatusJson);

            expect(ss.stationId, '0');
            expect(ss.bikesAvailable, 5);
            expect(ss.docksAvailable, 10);
            expect(ss.docksDisabled, 2);
            expect(ss.isInstalled, true);
            expect(ss.isRenting, true);
            expect(ss.isReturning, false);
            expect(ss.vehicleTypesAvailable.length, 1);
            expect(ss.vehicleTypesAvailable.first.vehicleTypeId, 'bike');
            expect(ss.vehicleTypesAvailable.first.count, 5);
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
