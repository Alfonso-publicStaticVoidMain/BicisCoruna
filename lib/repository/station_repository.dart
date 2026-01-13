import 'package:biciscoruna/error/app_error.dart';
import 'package:biciscoruna/error/error_sink.dart';

import '../models/station.dart';
import '../models/station_info.dart';
import '../models/station_status.dart';
import 'api_client.dart';

class StationRepository {
    final ApiClient api;

    ErrorSink errorSink;

    StationRepository(this.api, this.errorSink);

    Future<List<Station>> getStations() async {
        final infoList = await _fetchStationInfo();
        final statusList = await fetchStationStatus();
        final statusById = {for (final s in statusList) s.stationId : s};

        return infoList
            .where((info) => statusById.containsKey(info.stationId))
            .map((info) => Station(info: info, status: statusById[info.stationId]!))
            .toList();
    }

    /// Fetches the [StationInfo] about the stations, by calling the [api]'s [getJson] method on the endpoint
    /// "station_information".
    Future<List<StationInfo>> _fetchStationInfo() async {
        try {
            final Map<String, dynamic> json = await api.getJson("station_information");

            return (json['data']['stations'] as List)
                .map((stationJson) => StationInfo.fromJson(stationJson))
                .where((stationInfo) => stationInfo.capacity > 0)
                .toList();
        } catch (exception, stackTrace) {
            errorSink.reportError(AppError(
                message: "Error reading Station Info ${exception.toString()}",
                cause: exception,
                stackTrace: stackTrace
            ));
            return [];
        }
    }

    /// Fetches the [StationStatus] about the stations, by calling the [api]'s [getJson] method on the endpoint
    /// "station_status".
    Future<List<StationStatus>> fetchStationStatus() async {
        try {
            final Map<String, dynamic> json = await api.getJson("station_status");

            return (json['data']['stations'] as List)
                .map((stationStatus) => StationStatus.fromJson(stationStatus))
                .toList();
        } catch (exception, stackTrace) {
            errorSink.reportError(AppError(
                message: "Error reading Station Status ${exception.toString()}",
                cause: exception,
                stackTrace: stackTrace
            ));
            return [];
        }
    }
}
