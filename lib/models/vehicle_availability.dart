class VehicleAvailability {
    final String vehicleTypeId;
    final int count;

    const VehicleAvailability({
        required this.vehicleTypeId,
        required this.count,
    });

    factory VehicleAvailability.fromJson(Map<String, dynamic> json) =>
        VehicleAvailability(
            vehicleTypeId: json['vehicle_type_id'] as String,
            count: json['count'] as int
        );

}
