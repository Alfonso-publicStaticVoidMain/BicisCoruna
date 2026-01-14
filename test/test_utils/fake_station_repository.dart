import 'dart:io';
import 'package:biciscoruna/models/station.dart';
import 'package:biciscoruna/repository/https_api_client.dart';
import 'package:biciscoruna/repository/station_repository.dart';
import 'console_log.dart';

class FakeStationRepository extends StationRepository {
    List<Station> fakeStations;

    FakeStationRepository(this.fakeStations) : super(HttpApiClient(), ConsoleLog());

    @override
    Future<List<Station>> getStations() async {
        sleep(Duration(seconds: 1));
        return fakeStations;
    }

}
