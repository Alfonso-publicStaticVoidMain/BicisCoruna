import 'package:biciscoruna/error/app_error.dart';
import 'package:biciscoruna/error/error_sink.dart';

class ConsoleLog implements ErrorSink {

    static final ConsoleLog _instance = ConsoleLog._();

    ConsoleLog._();

    factory ConsoleLog() => _instance;

    @override
    AppError? getLastError() => null;

    @override
    void reportError({String? message, Object? cause, StackTrace? stackTrace}) => print(message);

}
