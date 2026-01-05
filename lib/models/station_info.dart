class StationInfo {
    final String stationId;
    final String name;
    final double lat;
    final double lon;
    final String? address;
    final int capacity;
    final bool isChargingStation;

    const StationInfo({
        required this.stationId,
        required this.name,
        required this.lat,
        required this.lon,
        this.address,
        required this.capacity,
        required this.isChargingStation,
    });

    factory StationInfo.fromJson(Map<String, dynamic> json) =>
        StationInfo(
            stationId: json['station_id'] as String,
            name: json['name'] as String,
            lat: (json['lat'] as num).toDouble(),
            lon: (json['lon'] as num).toDouble(),
            address: json['address'] as String?,
            capacity: json['capacity'] as int,
            isChargingStation: json['is_charging_station'] as bool
        );

}
