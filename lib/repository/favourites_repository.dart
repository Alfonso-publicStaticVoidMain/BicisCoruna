import 'dart:io';
import 'package:path_provider/path_provider.dart';

class FavouritesRepository {

    String filePath;

    FavouritesRepository(this.filePath);

    /// Gets the expected location of the favourites file.
    Future<File> _favouritesFile() async {
        final Directory dir = await getApplicationDocumentsDirectory();
        return File('${dir.path}$filePath');
    }

    /// Gets the parsed contents of the favourites file, if present. Otherwise, initializes a new empty file and
    /// returns an empty set.
    Future<Set<String>> getFavourites() async {
        final File file = await _favouritesFile();
        if (!await file.exists()) {
            await file.create(recursive: true);
            await file.writeAsString("");
            return {};
        }
        final String contents = await file.readAsString();
        return _parseCsvFileContents(contents);
    }

    /// Saves the given set of strings to the local file storing the favourite ids.
    Future<void> saveFavourites(Set<String> favSet) async {
        final File file = await _favouritesFile();
        await file.writeAsString(favSet.join(','), flush: true);
    }

    /// Parses the content of the favourites file into a set containing the ids of the favourite [Station]s.
    Set<String> _parseCsvFileContents(String fileContents) {
        if (fileContents.trim().isEmpty) return {};
        return fileContents
            .split(',')
            .map((part) => part.trim())
            .where((part) => part.isNotEmpty)
            .toSet();
    }

}
