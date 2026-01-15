/// Product class of an error message, the object thrown that caused the error and its stack trace.
class AppError {
    final String? message;
    final Object? cause;
    final StackTrace? stackTrace;
    final bool dismissed;

    AppError({required this.message, this.cause, this.stackTrace}) : dismissed = false;

    AppError._(this.message, this.cause, this.stackTrace, this.dismissed);

    /// Factory constructor that simply stores a message.
    factory AppError.fromMessage(String message) => AppError(message: message);

    /// Factory constructor that stores the given [Object] as a cause, its [String] representation as message, and the
    /// given [StackTrace].
    factory AppError.exception(Object e, StackTrace st) => AppError(message: e.toString(), cause: e, stackTrace: st);

    /// Creates a new error with the same attributes but has [dismissed] set to true.
    AppError dismiss() => AppError._(message, cause, stackTrace, true);
}