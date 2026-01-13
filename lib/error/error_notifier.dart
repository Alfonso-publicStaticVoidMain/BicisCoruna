import 'package:flutter/material.dart';
import 'app_error.dart';
import 'error_sink.dart';

class ErrorNotifier extends ChangeNotifier implements ErrorSink {
    AppError? _error;
    AppError? get error => _error;

    String? get errorMessage => _error?.message;
    Object? get errorCause => _error?.cause;
    StackTrace? get errorStackTrace => _error?.stackTrace;

    @override
    void reportError(AppError error) {
        _error = error;
        notifyListeners();
    }

    void clear() {
        _error = null;
        notifyListeners();
    }
}
