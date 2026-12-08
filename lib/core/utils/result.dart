sealed class Result<S, F> {}

final class Success<S, F> extends Result<S, F> {
  final S data;

  Success(this.data);
}

final class ResultFailure<S, F> extends Result<S, F> {
  final F error;

  ResultFailure(this.error);
}
