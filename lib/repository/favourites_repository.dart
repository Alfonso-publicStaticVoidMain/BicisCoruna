import 'dart:io';
import 'package:biciscoruna/error/error_sink.dart';
import 'package:path_provider/path_provider.dart';

import '../error/app_error.dart';

class FavouritesRepository {

    String filePath;
    ErrorSink errorSink;

    FavouritesRepository(this.filePath, this.errorSink);

    /// Gets the expected location of the favourites file.
    Future<File> _favouritesFile() async {
        final Directory dir = await getApplicationDocumentsDirectory();
        return File('${dir.path}$filePath');
    }

    /// Gets the parsed contents of the favourites file, if present. Otherwise, initializes a new empty file and
    /// returns an empty set.
    Future<Set<String>> getFavourites() async {
        try {
            final File file = await _favouritesFile();
            if (!await file.exists()) {
                await file.create(recursive: true);
                await file.writeAsString("");
                return {};
            }
            final String contents = await file.readAsString();
            return _parseCsvFileContents(contents);
        }
        catch (exception, stackTrace) {
            errorSink.reportError(AppError(
                message: "Error loading favourites: ${exception.toString()}",
                cause: exception,
                stackTrace: stackTrace
            ));
            return {};
        }
    }

    /// Saves the given set of strings to the local file storing the favourite ids.
    Future<void> saveFavourites(Set<String> favSet) async {
        try {
            final File file = await _favouritesFile();
            await file.writeAsString(favSet.join(','), flush: true);
        }
        catch (exception, stackTrace) {
            errorSink.reportError(AppError(
                message: "Error saving favourites: ${exception.toString()}",
                cause: exception,
                stackTrace: stackTrace
            ));
            return;
        }  

    }

    /// Parses the content of the favourites file into a set containing the ids of the favourite [Station]s.
    Set<String> _parseCsvFileContents(String fileContents) {
        if (fileContents.trim().isEmpty) return {};
        return fileContents
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toSet();
    }

}
