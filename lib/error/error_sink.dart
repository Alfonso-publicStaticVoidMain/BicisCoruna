import 'package:flutter/cupertino.dart';

import 'app_error.dart';

abstract class ErrorSink extends ChangeNotifier {
    void reportError({String? message, Object? cause, StackTrace? stackTrace});
    AppError? getLastError();
    void clear();
    void dismiss(AppError error);
}
