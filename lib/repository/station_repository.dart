import '../models/station_info.dart';
import '../models/station_status.dart';
import 'api_client.dart';

class StationRepository {
    final ApiClient api;

    const StationRepository(this.api);

    Future<List<StationInfo>> fetchStationInfo() async {
        final Map<String, dynamic> json = await api.getJson('station_information');
        final List<dynamic> stations = json['data']['stations'] as List;

        return stations
            .map((e) => StationInfo.fromJson(e))
            .toList();
    }

    Future<List<StationStatus>> fetchStationStatus() async {
        final Map<String, dynamic> json = await api.getJson('station_status');
        final List<dynamic> stations = json['data']['stations'] as List;

        return stations
            .map((e) => StationStatus.fromJson(e))
            .toList();
    }
}
