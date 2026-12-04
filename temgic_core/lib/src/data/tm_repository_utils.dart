import '../errors/tm_exceptions.dart';
import '../errors/tm_failures.dart';
import '../result/tm_result.dart';

/// Runs a repository action and converts any thrown error into a [TmResult].
///
/// [TmAppException]s are mapped to their matching [TmFailure]; anything else
/// becomes a [TmUnknownFailure]. The raw error text is stored **only** in the
/// failure's `technicalMessage` (for logs) and is never exposed to the UI.
Future<TmResult<T>> tmHandleRepositoryCall<T>({required Future<T> Function() action, required String operation}) async {
  try {
    final result = await action();
    return TmSuccess(result);
  } on TmAppException catch (e) {
    return TmError(tmMapExceptionToFailure(e));
  } catch (e) {
    return TmError(TmUnknownFailure(technicalMessage: '[$operation] $e'));
  }
}

/// Maps a technical [TmAppException] to its corresponding [TmFailure].
TmFailure tmMapExceptionToFailure(TmAppException exception) {
  return switch (exception) {
    TmServerException() => TmServerFailure(technicalMessage: exception.message),
    TmConnectionException() => TmConnectionFailure(technicalMessage: exception.message),
    TmCacheException() => TmCacheFailure(technicalMessage: exception.message),
    TmDataBaseException() => TmDataBaseFailure(technicalMessage: exception.message),
    TmUnauthorizedException() => TmAuthenticationFailure(technicalMessage: exception.message),
    TmForbiddenException() => TmPermissionFailure(technicalMessage: exception.message),
    TmNotFoundException() => TmNotFoundFailure(technicalMessage: exception.message),
    TmValidationException() => TmValidationFailure(technicalMessage: exception.message),
    TmCustomTimeoutException() => TmTimeoutFailure(technicalMessage: exception.message),
    TmDataUnavailableException() => TmDataUnavailableFailure(technicalMessage: exception.message),
    TmUnknownException() => TmUnknownFailure(technicalMessage: exception.message),
    _ => TmUnknownFailure(technicalMessage: exception.message),
  };
}
