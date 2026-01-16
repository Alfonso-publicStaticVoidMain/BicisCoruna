import 'package:biciscoruna/error/app_error.dart';
import 'package:biciscoruna/error/error_sink.dart';
import 'package:flutter/cupertino.dart';

class ConsoleLog extends ChangeNotifier implements ErrorSink {
    AppError? _error;

    static final ConsoleLog _instance = ConsoleLog._();

    ConsoleLog._();

    factory ConsoleLog() => _instance;

    @override
    AppError? getLastError() => (_error == null || _error!.dismissed) ? null : _error;

    @override
    void reportError({String? message, Object? cause, StackTrace? stackTrace}) {
        print(message);
        _error = AppError(message: message, cause: cause, stackTrace: stackTrace);
        notifyListeners();
    }

    @override
    void clear() { _error = null; }

    @override
    void dismiss(AppError error) { if (_error == error) _error = error.dismiss(); }

}
