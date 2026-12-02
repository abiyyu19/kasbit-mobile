class Failure implements Exception {
  const new({
    required this.message,
    this.statusCode,
    this.originalError,
    this.stackTrace,
  });

  factory fromException(
    Object exception, {
    StackTrace? stackTrace,
  }) {
    if (exception is Failure) {
      return exception;
    }

    return Failure(
      message: exception.toString(),
      originalError: exception,
      stackTrace: stackTrace,
    );
  }

  final String message;
  final int? statusCode;
  final Object? originalError;
  final StackTrace? stackTrace;

  @override
  String toString() => message;
}
