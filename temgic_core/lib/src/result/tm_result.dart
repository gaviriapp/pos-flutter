import '../errors/tm_failures.dart';

/// Result of an operation that can either succeed with data or fail.
///
/// Use pattern matching through [when] (or Dart `switch`) to handle both cases.
sealed class TmResult<T> {
  const TmResult();

  /// Whether this result is a [TmSuccess].
  bool get isSuccess => this is TmSuccess<T>;

  /// Whether this result is a [TmError].
  bool get isError => this is TmError<T>;

  /// The value when successful, otherwise `null`.
  T? get dataOrNull => switch (this) {
    TmSuccess<T>(:final data) => data,
    TmError<T>() => null,
  };

  /// The failure when unsuccessful, otherwise `null`.
  TmFailure? get failureOrNull => switch (this) {
    TmSuccess<T>() => null,
    TmError<T>(:final failure) => failure,
  };

  /// Pattern matching helper over [TmSuccess] and [TmError].
  R when<R>({required R Function(T data) success, required R Function(TmFailure failure) error}) {
    return switch (this) {
      TmSuccess<T>(:final data) => success(data),
      TmError<T>(:final failure) => error(failure),
    };
  }
}

class TmSuccess<T> extends TmResult<T> {
  final T data;

  const TmSuccess(this.data);
}

class TmError<T> extends TmResult<T> {
  final TmFailure failure;

  const TmError(this.failure);
}
