/// Base class for all application exceptions.
///
/// Exceptions are **technical**: they travel through the datasource/API layers
/// and are converted into a `TmFailure` by the repository layer. Their
/// [message] is meant for logs, never for the end user.
abstract class TmAppException implements Exception {
  final String? message;

  TmAppException({this.message});

  @override
  String toString() => message ?? runtimeType.toString();
}

class TmServerException extends TmAppException {
  TmServerException({super.message});
}

class TmCacheException extends TmAppException {
  TmCacheException({super.message});
}

class TmConnectionException extends TmAppException {
  TmConnectionException({super.message});
}

class TmDataBaseException extends TmAppException {
  TmDataBaseException({super.message});
}

class TmUnknownException extends TmAppException {
  TmUnknownException({super.message});
}

class TmValidationException extends TmAppException {
  TmValidationException({super.message});
}

class TmCustomTimeoutException extends TmAppException {
  TmCustomTimeoutException({super.message});
}

class TmNotFoundException extends TmAppException {
  TmNotFoundException({super.message});
}

class TmForbiddenException extends TmAppException {
  TmForbiddenException({super.message});
}

class TmUnauthorizedException extends TmAppException {
  TmUnauthorizedException({super.message});
}

class TmDataUnavailableException extends TmAppException {
  TmDataUnavailableException({super.message});
}
