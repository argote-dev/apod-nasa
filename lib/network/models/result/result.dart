sealed class Result<T> {
  const Result();
  factory Result.success(T value) => Success(value);
  factory Result.failure(Exception error) => Failure(error);
}

final class Success<T> extends Result<T> {
  const Success(this.value);
  final T value;
}

final class Failure<T> extends Result<T> {
  const Failure(this.error);
  final Exception error;
}