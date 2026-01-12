
import 'package:biciscoruna/models/station_info.dart';
import 'package:biciscoruna/models/station_status.dart';
import 'package:biciscoruna/repository/station_repository.dart';

class FakeRepository extends StationRepository {
    FakeRepository(super.api);

    @override
    Future<List<StationInfo>> fetchStationInfo() async {
        return [
            StationInfo(stationId: "1", name: "A", lat: 0.0, lon: 0.0, capacity: 2, isChargingStation: false),
            StationInfo(stationId: "2", name: "A", lat: 0.0, lon: 0.0, capacity: 2, isChargingStation: false),
        ];
    }

    // @override
    // Future<List<StationStatus>> fetchStationStatus() async {
    //     return [
    //         StationStatus(stationId: "1", bikesAvailable: 2, docksAvailable: 0, docksDisabled: 0, isInstalled: true, isRenting: true, isReturning: true, vehicleTypesAvailable: []),
    //         StationStatus(stationId: "2", bikesAvailable: 2, docksAvailable: 0, docksDisabled: 0, isInstalled: true, isRenting: true, isReturning: true, vehicleTypesAvailable: [])
    //     ];
    // }

}
