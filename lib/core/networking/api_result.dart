import 'package:hr/core/error/error.dart';

/// Result of every repo call: [Success] with data or [Failure] with the error.
sealed class ApiResult<T> {
  const ApiResult();

  const factory ApiResult.success(T data) = Success<T>;
  const factory ApiResult.failure(RemoteServerFailure error) = Failure<T>;

  R when<R>({required R Function(T data) success, required R Function(RemoteServerFailure error) failure}) =>
      switch (this) {
        Success<T>(:final data) => success(data),
        Failure<T>(:final error) => failure(error),
      };
}

final class Success<T> extends ApiResult<T> {
  final T data;
  const Success(this.data);
}

final class Failure<T> extends ApiResult<T> {
  final RemoteServerFailure error;
  const Failure(this.error);
}
