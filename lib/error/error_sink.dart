import 'app_error.dart';

abstract class ErrorSink {
    void reportError(AppError error);
    AppError? getLastError();
}
