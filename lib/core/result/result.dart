import 'package:kasbit/core/error/failure.dart';

sealed class Result<T> {
  const new();

  factory ok(T value) => Ok<T>(value);

  factory error(Failure error) => Error<T>(error);
}

final class Ok<T> extends Result<T> {
  const new(this.value);

  final T value;
}

final class Error<T> extends Result<T> {
  const new(this.error);

  final Failure error;
}
