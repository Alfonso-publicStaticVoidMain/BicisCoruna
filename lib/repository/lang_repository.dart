import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../error/error_sink.dart';
import '../localization/language.dart';

class LangRepository {

    String filePath;
    ErrorSink errorSink;

    LangRepository(this.filePath, this.errorSink);

    /// Gets the expected location of the preferred language file.
    Future<File> localizationFile() async {
        final Directory dir = await getApplicationDocumentsDirectory();
        return File('${dir.path}/language.txt');
    }

    Future<Language?> getLanguage() async {
        try {
            final File file = await localizationFile();
            if (!await file.exists()) {
                await file.create(recursive: true);
                return null;
            }
            return Language.fromString(await file.readAsString());
        } catch (obj, stackTrace) {
            errorSink.reportError(
                message: "Error loading language: ${obj.toString()}",
                cause: obj,
                stackTrace: stackTrace
            );
            return null;
        }
    }

    /// Saves the current language's code on the local file, overwriting the previous contents.
    Future<void> saveLanguage(Language lang) async {
        try {
            final File file = await localizationFile();
            await file.writeAsString(lang.name);
        }
        catch (obj, stackTrace) {
            errorSink.reportError(
                message: "Error saving language: ${obj.toString()}",
                cause: obj,
                stackTrace: stackTrace
            );
        }
    }

}
