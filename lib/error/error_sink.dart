import 'app_error.dart';

abstract class ErrorSink {
    void reportError({String? message, Object? cause, StackTrace? stackTrace});
    AppError? getLastError();
}
