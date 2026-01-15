import 'vehicle_availability.dart';

class StationStatus {
    final String stationId;
    final int bikesAvailable;
    final int docksAvailable;
    final int docksDisabled;
    final DateTime lastReported;
    final bool isInstalled;
    final bool isRenting;
    final bool isReturning;
    final List<VehicleAvailability> vehicleTypesAvailable;

    const StationStatus({
        required this.stationId,
        required this.bikesAvailable,
        required this.docksAvailable,
        required this.docksDisabled,
        required this.lastReported,
        required this.isInstalled,
        required this.isRenting,
        required this.isReturning,
        required this.vehicleTypesAvailable,
    });

    factory StationStatus.fromJson(Map<String, dynamic> json) =>
        StationStatus(
            stationId: json['station_id'] as String,
            bikesAvailable: json['num_bikes_available'] as int,
            docksAvailable: json['num_docks_available'] as int,
            docksDisabled: json['num_docks_disabled'] as int,
            lastReported: DateTime.fromMillisecondsSinceEpoch(json['last_reported'] * 1000, isUtc: true).toLocal(),
            isInstalled: json['is_installed'] as bool,
            isRenting: json['is_renting'] as bool,
            isReturning: json['is_returning'] as bool,
            vehicleTypesAvailable: (json['vehicle_types_available'] as List)
                .map((e) => VehicleAvailability.fromJson(e))
                .toList()
        );

    /// The [lastReported] attribute formatted in format HH:mm.
    String get timeUpdated =>
        '${lastReported.hour.toString().padLeft(2, '0')}:${lastReported.minute.toString().padLeft(2, '0')}';
}
