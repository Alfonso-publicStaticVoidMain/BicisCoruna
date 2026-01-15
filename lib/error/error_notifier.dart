import 'package:flutter/material.dart';
import 'app_error.dart';
import 'error_sink.dart';

/// Singleton class that stores [AppError]s on a [List]
class ErrorNotifier extends ChangeNotifier implements ErrorSink {
    final List<AppError> _errorList = [];

    static final ErrorNotifier _instance = ErrorNotifier._();

    ErrorNotifier._();

    factory ErrorNotifier() => _instance;

    @override
    void reportError({String? message, Object? cause, StackTrace? stackTrace}) {
        _errorList.add(AppError(message: message, cause: cause, stackTrace: stackTrace));
        notifyListeners();
    }

    @override
    AppError? getLastError() => _errorList.isEmpty ? null : _errorList.last;

    @override
    void clear() {
        _errorList.clear();
        notifyListeners();
    }
}
