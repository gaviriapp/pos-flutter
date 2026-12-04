import '../result/tm_result.dart';

/// Contract every use case must implement.
///
/// A use case always returns a [TmResult] and works with domain entities,
/// never with data models or raw exceptions.
abstract class TmUseCase<T, Params> {
  Future<TmResult<T>> call(Params params);
}

/// Parameters placeholder for use cases that need no input.
class TmNoParams {
  const TmNoParams();
}
