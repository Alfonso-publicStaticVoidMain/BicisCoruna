import 'package:biciscoruna/models/station.dart';
import 'package:biciscoruna/repository/api_client.dart';
import 'package:biciscoruna/repository/station_repository.dart';

import 'failed_api_client.dart';

class FailedStationRepository extends StationRepository {
    final String message;

    FailedStationRepository(this.message, {ApiClient? apiClient}) : super(apiClient ?? FailedApiClient(message));

    @override
    Future<List<Station>> getStations() async => throw Exception(message);

}
