import 'package:biciscoruna/models/station_info.dart';
import 'package:biciscoruna/models/station_status.dart';
import 'package:biciscoruna/models/vehicle_availability.dart';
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

        test("Parsing malformed Station Info (station_id must be a String)", () {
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

        test("Parsing malformed Station Info (is_charging_station must be a bool)", () {
            final Map<String, dynamic> stationInfoJson = {
                'station_id' : '0',
                'name' : 'Estación ficticia',
                'lat' : 0.0,
                'lon' : 0.0,
                'address' : 'Calle A',
                'capacity' : 20,
                'is_charging_station' : 'true' // Must be a bool, not a String
            };

            expect(() => StationInfo.fromJson(stationInfoJson), throwsA(anything));
        });

        test("Parsing malformed Station Info (missing required field)", () {
            final Map<String, dynamic> stationInfoJson = {
                // 'station_id' missing
                'name' : 'Estación ficticia',
                'lat' : 0.0,
                'lon' : 0.0,
                'address' : 'Calle A',
                'capacity' : 20,
                'is_charging_station' : true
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

        test("Parsing malformed Station Status (station_id must be a String)", () {
            final Map<String, dynamic> stationStatusJson = {
                'station_id': 0, // must be a String, not an int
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

        test("Parsing malformed Station Status (last_reporte must be an int)", () {
            final Map<String, dynamic> stationStatusJson = {
                'station_id': '0',
                'num_bikes_available': 5,
                'num_docks_available': 10,
                'num_docks_disabled': 2,
                'last_reported': '1', // must be an int, not a String
                'is_installed': true,
                'is_renting': true,
                'is_returning': false,
                'vehicle_types_available': []
            };

            expect(() => StationStatus.fromJson(stationStatusJson), throwsA(anything));
        });

        test("Parsing malformed Station Status (vehicle_types_available must be a List)", () {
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

        test("Parsing malformed Station Status (missing required field)", () {
            final Map<String, dynamic> stationStatusJson = {
                'station_id': '0',
                // 'num_bikes_available' missing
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

    });

    group("Parsing VehicleAvailability", () {
        test("Parsing well-formed Vehicle Availability", () {
            final Map<String, dynamic> vehicleAvailabilityJson = {
                'vehicle_type_id': 'bike',
                'count': 3
            };

            final VehicleAvailability availability = VehicleAvailability.fromJson(vehicleAvailabilityJson);

            expect(availability.vehicleTypeId, 'bike');
            expect(availability.count, 3);
        });

        test("Parsing malformed Vehicle Availability (wrong vehicle_type_id type)", () {
            final Map<String, dynamic> vehicleAvailabilityJson = {
                'vehicle_type_id': 123, // Must be a String
                'count': 3
            };

            expect(() => VehicleAvailability.fromJson(vehicleAvailabilityJson), throwsA(anything));
        });

        test("Parsing malformed Vehicle Availability (wrong count type)", () {
            final Map<String, dynamic> vehicleAvailabilityJson = {
                'vehicle_type_id': 'bike',
                'count': '3' // Must be an int
            };

            expect(() => VehicleAvailability.fromJson(vehicleAvailabilityJson), throwsA(anything));
        });

        test("Parsing malformed Vehicle Availability (missing vehicle_type_id)", () {
            final Map<String, dynamic> vehicleAvailabilityJson = {
                'count': 3
            };

            expect(() => VehicleAvailability.fromJson(vehicleAvailabilityJson), throwsA(anything));
        });

        test("Parsing malformed Vehicle Availability (missing count)", () {
            final Map<String, dynamic> vehicleAvailabilityJson = {
                'vehicle_type_id': 'bike'
            };

            expect(() => VehicleAvailability.fromJson(vehicleAvailabilityJson), throwsA(anything));
        });

    });

}
