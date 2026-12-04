import '../i18n/tm_messages.dart';

/// Base class for every failure returned by the core layers.
///
/// A failure carries a semantic [type] used to build the localized
/// [userMessage], and an optional [technicalMessage] meant **only for logs**.
/// The technical message must never be shown to the end user.
abstract class TmFailure implements Exception {
  final String? technicalMessage;

  const TmFailure({this.technicalMessage});

  /// Semantic category of this failure.
  TmFailureType get type;

  /// Controlled, localized message safe to display in the UI.
  String get userMessage => TmMessages.failures(type);

  @override
  String toString() => technicalMessage ?? 'TmFailure(${type.name})';
}

class TmServerFailure extends TmFailure {
  const TmServerFailure({super.technicalMessage});

  @override
  TmFailureType get type => TmFailureType.server;
}

class TmCacheFailure extends TmFailure {
  const TmCacheFailure({super.technicalMessage});

  @override
  TmFailureType get type => TmFailureType.cache;
}

class TmConnectionFailure extends TmFailure {
  const TmConnectionFailure({super.technicalMessage});

  @override
  TmFailureType get type => TmFailureType.connection;
}

class TmAuthenticationFailure extends TmFailure {
  const TmAuthenticationFailure({super.technicalMessage});

  @override
  TmFailureType get type => TmFailureType.authentication;
}

class TmSynchronizationFailure extends TmFailure {
  const TmSynchronizationFailure({super.technicalMessage});

  @override
  TmFailureType get type => TmFailureType.synchronization;
}

class TmDataBaseFailure extends TmFailure {
  const TmDataBaseFailure({super.technicalMessage});

  @override
  TmFailureType get type => TmFailureType.database;
}

class TmPermissionFailure extends TmFailure {
  const TmPermissionFailure({super.technicalMessage});

  @override
  TmFailureType get type => TmFailureType.permission;
}

class TmNotFoundFailure extends TmFailure {
  const TmNotFoundFailure({super.technicalMessage});

  @override
  TmFailureType get type => TmFailureType.notFound;
}

class TmValidationFailure extends TmFailure {
  const TmValidationFailure({super.technicalMessage});

  @override
  TmFailureType get type => TmFailureType.validation;
}

class TmTimeoutFailure extends TmFailure {
  const TmTimeoutFailure({super.technicalMessage});

  @override
  TmFailureType get type => TmFailureType.timeout;
}

class TmDataUnavailableFailure extends TmFailure {
  const TmDataUnavailableFailure({super.technicalMessage});

  @override
  TmFailureType get type => TmFailureType.dataUnavailable;
}

class TmUnknownFailure extends TmFailure {
  const TmUnknownFailure({super.technicalMessage});

  @override
  TmFailureType get type => TmFailureType.unknown;
}
