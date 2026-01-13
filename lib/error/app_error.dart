class AppError {
    final String? message;
    final Object? cause;
    final StackTrace? stackTrace;

    AppError({required this.message, this.cause, this.stackTrace});

    factory AppError.fromMessage(String message) => AppError(message: message);

    factory AppError.exception(Exception e, StackTrace st) => AppError(message: e.toString(), cause: e, stackTrace: st);

}