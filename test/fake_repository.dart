import 'package:biciscoruna/models/station.dart';
import 'package:biciscoruna/repository/api_client.dart';
import 'package:biciscoruna/repository/station_repository.dart';

class FakeRepository extends StationRepository {
    List<Station> fakeStations;

    FakeRepository(this.fakeStations) : super(ApiClient());

    @override
    Future<List<Station>> getStations() async => fakeStations;

    @override
    Future<void> saveFavourites(Set<String> favs) async { }

}
