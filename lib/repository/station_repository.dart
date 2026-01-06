import '../models/station_info.dart';
import '../models/station_status.dart';
import 'api_client.dart';

class StationRepository {
    final ApiClient api;

    const StationRepository(this.api);

    Future<List<StationInfo>> fetchStationInfo() async {
        final Map<String, dynamic> json = await api.getJson('station_information');

        return (json['data']['stations'] as List)
            .map((stationJson) => StationInfo.fromJson(stationJson))
            .where((stationInfo) => stationInfo.capacity > 0)
            .toList();
    }

    Future<List<StationStatus>> fetchStationStatus() async {
        final Map<String, dynamic> json = await api.getJson('station_status');

        return (json['data']['stations'] as List)
            .map((stationStatus) => StationStatus.fromJson(stationStatus))
            .toList();
    }
}
