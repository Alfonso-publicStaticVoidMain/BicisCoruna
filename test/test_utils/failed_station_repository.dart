import 'package:biciscoruna/models/station.dart';
import 'package:biciscoruna/repository/station_repository.dart';

class FailedStationRepository extends StationRepository {
    final String message;

    FailedStationRepository(this.message, super.apiClient, super.errorSink);

    @override
    Future<List<Station>> getStations() async {
        errorSink.reportError(message: message);
        return [];
    }
}
