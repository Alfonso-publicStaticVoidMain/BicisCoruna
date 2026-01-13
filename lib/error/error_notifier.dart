import 'package:flutter/material.dart';
import 'app_error.dart';
import 'error_sink.dart';

class ErrorNotifier extends ChangeNotifier implements ErrorSink {
    final List<AppError> _errorList = [];

    static final ErrorNotifier _instance = ErrorNotifier._();

    ErrorNotifier._();

    factory ErrorNotifier() => _instance;

    @override
    void reportError(AppError error) {
        _errorList.add(error);
        notifyListeners();
    }

    void clear() {
        _errorList.clear();
        notifyListeners();
    }

    @override
    AppError? getLastError() => _errorList.last;
}
