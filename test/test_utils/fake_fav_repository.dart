import 'package:biciscoruna/repository/favourites_repository.dart';

import 'console_log.dart';

class FakeFavRepository extends FavouritesRepository {
    Set<String> favIds;

    FakeFavRepository(this.favIds) : super("", ConsoleLog());

    @override
    Future<Set<String>> getFavourites() async => favIds;

    @override
    Future<void> saveFavourites(Set<String> favSet) async => favIds = favSet;

}
