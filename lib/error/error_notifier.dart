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
    AppError? getLastError() {
        final Iterable<AppError> activeErrors = _errorList.where((e) => !e.dismissed);
        return activeErrors.isEmpty ? null : activeErrors.last;
    }

    @override
    void clear() {
        _errorList.clear();
        notifyListeners();
    }

    @override
    void dismiss(AppError error) {
        final int index = _errorList.indexOf(error);
        if (index == -1) return;

        _errorList[index] = error.dismiss();
        notifyListeners();
    }
}
