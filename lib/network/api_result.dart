sealed class ApiResult<T> {}

class Success<T> extends ApiResult<T> {
  final T? data;

  Success({required this.data});
}

class Failure<T> extends ApiResult<T> {
  final String? error;

  Failure(this.error);
}
