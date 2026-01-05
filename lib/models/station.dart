import 'station_status.dart';
import 'station_info.dart';
import 'vehicle_availability.dart';

class Station {
    final StationInfo info;
    final StationStatus status;

    // I trust that the information is coherent, so no checks are performed, but some may be recommended:
    //      info.stationId == status.stationId
    //      info.capacity == status.bikesAvailable + status.docksAvailable
    const Station({
        required this.info,
        required this.status,
    });

    // Info fields
    String get id => info.stationId;
    String get name => info.name;
    double get lat => info.lat;
    double get lon => info.lon;
    String? get address => info.address;
    int get capacity => info.capacity;
    bool get isChargingStation => info.isChargingStation;

    // Status fields
    int get bikesAvailable => status.bikesAvailable;
    int get docksAvailable => status.docksAvailable;
    int get docksDisabled => status.docksDisabled;
    bool get isInstalled => status.isInstalled;
    bool get isRenting => status.isRenting;
    bool get isReturning => status.isReturning;
    List<VehicleAvailability> get vehicleTypesAvailable => status.vehicleTypesAvailable;

    Station withStatus(StationStatus s) => Station(info: info, status: s);

    @override
    String toString() => 'Station(id: $id, name: $name, bikesAvailable: $bikesAvailable)';

}