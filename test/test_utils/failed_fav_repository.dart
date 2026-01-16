import 'package:biciscoruna/repository/favourites_repository.dart';

class FailedFavRepository extends FavouritesRepository {
    String message;

    FailedFavRepository(this.message) : super("");

    @override
    Future<Set<String>> getFavourites() async => throw Exception(message);

    @override
    Future<void> saveFavourites(Set<String> favSet) async => { };

}
