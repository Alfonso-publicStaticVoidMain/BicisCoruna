class AppError {
    String? message;
    Object? cause;
    StackTrace? stackTrace;

    AppError(this.message, {this.cause, this.stackTrace});

    factory AppError.fromMessage(String message) => AppError(message);

}