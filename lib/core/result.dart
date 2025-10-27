sealed class Result<T> {}

class Unit {}

class Success<T> extends Result<T> {
  final T data;

  Success(this.data);

  Object? get value => null;
}

class Failure<T> extends Result<T> {
  final Exception error;
  final Object? value;

  Failure(this.error, [this.value]);
}

Result<Unit> successOfUnit() => Success(Unit());
