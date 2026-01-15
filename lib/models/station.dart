import 'station_status.dart';
import 'station_info.dart';
import 'vehicle_availability.dart';

class Station {
    final StationInfo info;
    final StationStatus status;

    const Station({required this.info, required this.status});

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

    /// Creates a new [Station] with the given [StationStatus].
    Station withStatus(StationStatus status) => Station(info: info, status: status);

    @override
    String toString() => "Station(id: $id, name: $name, bikesAvailable: $bikesAvailable)";

}