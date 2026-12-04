import 'dart:ui' show PlatformDispatcher;

/// Semantic categories a [TmFailure] can belong to.
///
/// The UI must never show raw exceptions. Failures carry a [TmFailureType]
/// which is translated into a controlled, localized `userMessage`.
enum TmFailureType {
  server,
  cache,
  connection,
  authentication,
  synchronization,
  database,
  permission,
  notFound,
  validation,
  timeout,
  dataUnavailable,
  unknown,
}

/// Errors that can happen during biometric authentication.
enum TmBiometricError {
  noHardware,
  hardwareUnavailable,
  notEnrolled,
  noCredentials,
  userCanceled,
  systemCanceled,
  temporaryLockout,
  lockout,
  authInProgress,
  uiUnavailable,
  timeout,
  fallbackRequested,
  deviceError,
  notAvailable,
  authenticationFailed,
  unknown,
}

/// Biometric methods available on the device, already classified.
enum TmBiometricType { fingerprint, face, notAvailable, notConfigured, noHardware }

/// Types of toast notifications with a default localized title.
enum TmNotificationType { success, error, warning, info }

typedef TmFailureMessageResolver = String Function(TmFailureType type);
typedef TmBiometricMessageResolver = String Function(TmBiometricError error);
typedef TmBiometricTypeResolver = String Function(TmBiometricType type);
typedef TmNotificationMessageResolver = String Function(TmNotificationType type);
typedef TmMessageResolver = String Function();

/// Central, overridable registry of controlled user-facing messages.
///
/// Core ships Spanish and English defaults and picks the language from the
/// device locale (via [PlatformDispatcher]). Spanish is the fallback for any
/// unsupported locale.
///
/// An app can override any resolver once at startup to use its own i18n
/// solution (for example `easy_localization`):
///
/// ```dart
/// TmMessages.failures = (type) => switch (type) {
///   TmFailureType.connection => LocaleKeys.errors_connection.tr(),
///   _ => LocaleKeys.errors_unknown.tr(),
/// };
/// ```
class TmMessages {
  TmMessages._();

  static TmFailureMessageResolver failures = _defaultFailureMessage;
  static TmBiometricMessageResolver biometric = _defaultBiometricMessage;
  static TmBiometricTypeResolver biometricType = _defaultBiometricType;
  static TmMessageResolver biometricReason = _defaultBiometricReason;
  static TmNotificationMessageResolver notifications = _defaultNotificationMessage;

  /// Restores every resolver to the built-in Spanish/English defaults.
  static void reset() {
    failures = _defaultFailureMessage;
    biometric = _defaultBiometricMessage;
    biometricType = _defaultBiometricType;
    biometricReason = _defaultBiometricReason;
    notifications = _defaultNotificationMessage;
  }

  /// Language code of the device locale, lowercased. Example: `es`, `en`.
  static String get languageCode => PlatformDispatcher.instance.locale.languageCode.toLowerCase();

  /// Whether the device locale should be served in English.
  static bool get isEnglish => languageCode == 'en';

  static Map<TmFailureType, String> get _failureTable => isEnglish ? _failureEn : _failureEs;
  static Map<TmBiometricError, String> get _biometricTable => isEnglish ? _biometricEn : _biometricEs;
  static Map<TmBiometricType, String> get _biometricTypeTable => isEnglish ? _biometricTypeEn : _biometricTypeEs;
  static Map<TmNotificationType, String> get _notificationTable => isEnglish ? _notificationEn : _notificationEs;
}

String _defaultFailureMessage(TmFailureType type) {
  final table = TmMessages._failureTable;
  return table[type] ?? table[TmFailureType.unknown]!;
}

String _defaultBiometricMessage(TmBiometricError error) {
  final table = TmMessages._biometricTable;
  return table[error] ?? table[TmBiometricError.unknown]!;
}

String _defaultBiometricType(TmBiometricType type) {
  final table = TmMessages._biometricTypeTable;
  return table[type] ?? table[TmBiometricType.notAvailable]!;
}

String _defaultBiometricReason() =>
    TmMessages.isEnglish ? 'Confirm your identity to continue.' : 'Confirma tu identidad para continuar.';

String _defaultNotificationMessage(TmNotificationType type) {
  final table = TmMessages._notificationTable;
  return table[type] ?? table[TmNotificationType.info]!;
}

const Map<TmFailureType, String> _failureEs = {
  TmFailureType.server: 'No pudimos completar la operación. Intenta de nuevo.',
  TmFailureType.cache: 'No pudimos acceder a los datos guardados localmente.',
  TmFailureType.connection: 'Revisa tu conexión a internet e intenta de nuevo.',
  TmFailureType.authentication: 'Tu sesión expiró. Inicia sesión nuevamente.',
  TmFailureType.synchronization: 'No pudimos sincronizar. Intenta de nuevo más tarde.',
  TmFailureType.database: 'Hubo un problema al acceder a la base de datos.',
  TmFailureType.permission: 'No tienes permisos para realizar esta acción.',
  TmFailureType.notFound: 'No encontramos la información solicitada.',
  TmFailureType.validation: 'Hay datos inválidos. Revisa el formulario.',
  TmFailureType.timeout: 'La operación tardó demasiado. Intenta de nuevo.',
  TmFailureType.dataUnavailable: 'La información no está disponible en este momento.',
  TmFailureType.unknown: 'Ocurrió un error inesperado. Intenta de nuevo.',
};

const Map<TmFailureType, String> _failureEn = {
  TmFailureType.server: 'We could not complete the operation. Please try again.',
  TmFailureType.cache: 'We could not access locally stored data.',
  TmFailureType.connection: 'Check your internet connection and try again.',
  TmFailureType.authentication: 'Your session has expired. Please log in again.',
  TmFailureType.synchronization: 'We could not synchronize. Please try again later.',
  TmFailureType.database: 'There was a problem accessing the database.',
  TmFailureType.permission: 'You do not have permission to perform this action.',
  TmFailureType.notFound: 'We could not find the requested information.',
  TmFailureType.validation: 'There is invalid data. Please check the form.',
  TmFailureType.timeout: 'The operation took too long. Please try again.',
  TmFailureType.dataUnavailable: 'The information is not available at this time.',
  TmFailureType.unknown: 'An unexpected error occurred. Please try again.',
};

const Map<TmBiometricError, String> _biometricEs = {
  TmBiometricError.noHardware: 'El dispositivo no cuenta con lector biométrico.',
  TmBiometricError.hardwareUnavailable: 'El sensor biométrico no está disponible temporalmente.',
  TmBiometricError.notEnrolled: 'No tienes huellas o rostro registrados en el dispositivo.',
  TmBiometricError.noCredentials: 'No hay credenciales configuradas en el dispositivo.',
  TmBiometricError.userCanceled: 'Cancelaste la autenticación.',
  TmBiometricError.systemCanceled: 'El sistema canceló la autenticación.',
  TmBiometricError.temporaryLockout: 'Demasiados intentos. Intenta de nuevo en unos segundos.',
  TmBiometricError.lockout: 'La biometría está bloqueada. Desbloquea tu dispositivo e intenta de nuevo.',
  TmBiometricError.authInProgress: 'Ya hay una autenticación en curso.',
  TmBiometricError.uiUnavailable: 'La interfaz de autenticación no está disponible.',
  TmBiometricError.timeout: 'La autenticación tardó demasiado. Intenta de nuevo.',
  TmBiometricError.fallbackRequested: 'Se solicitó un método de autenticación alternativo.',
  TmBiometricError.deviceError: 'Ocurrió un error en el dispositivo.',
  TmBiometricError.notAvailable: 'La autenticación biométrica no está disponible.',
  TmBiometricError.authenticationFailed: 'No pudimos verificar tu identidad. Intenta de nuevo.',
  TmBiometricError.unknown: 'Ocurrió un error inesperado durante la autenticación.',
};

const Map<TmBiometricError, String> _biometricEn = {
  TmBiometricError.noHardware: 'This device does not have a biometric sensor.',
  TmBiometricError.hardwareUnavailable: 'The biometric sensor is temporarily unavailable.',
  TmBiometricError.notEnrolled: 'You have no fingerprints or face registered on this device.',
  TmBiometricError.noCredentials: 'No credentials are set up on this device.',
  TmBiometricError.userCanceled: 'You canceled the authentication.',
  TmBiometricError.systemCanceled: 'The system canceled the authentication.',
  TmBiometricError.temporaryLockout: 'Too many attempts. Please try again in a few seconds.',
  TmBiometricError.lockout: 'Biometrics are locked. Unlock your device and try again.',
  TmBiometricError.authInProgress: 'An authentication is already in progress.',
  TmBiometricError.uiUnavailable: 'The authentication interface is not available.',
  TmBiometricError.timeout: 'Authentication took too long. Please try again.',
  TmBiometricError.fallbackRequested: 'An alternative authentication method was requested.',
  TmBiometricError.deviceError: 'A device error occurred.',
  TmBiometricError.notAvailable: 'Biometric authentication is not available.',
  TmBiometricError.authenticationFailed: 'We could not verify your identity. Please try again.',
  TmBiometricError.unknown: 'An unexpected error occurred during authentication.',
};

const Map<TmBiometricType, String> _biometricTypeEs = {
  TmBiometricType.fingerprint: 'Huella digital',
  TmBiometricType.face: 'Reconocimiento facial',
  TmBiometricType.notAvailable: 'Biometría no disponible',
  TmBiometricType.notConfigured: 'Biometría no configurada',
  TmBiometricType.noHardware: 'Sin hardware biométrico',
};

const Map<TmBiometricType, String> _biometricTypeEn = {
  TmBiometricType.fingerprint: 'Fingerprint',
  TmBiometricType.face: 'Face recognition',
  TmBiometricType.notAvailable: 'Biometrics not available',
  TmBiometricType.notConfigured: 'Biometrics not configured',
  TmBiometricType.noHardware: 'No biometric hardware',
};

const Map<TmNotificationType, String> _notificationEs = {
  TmNotificationType.success: 'Éxito',
  TmNotificationType.error: 'Error',
  TmNotificationType.warning: 'Advertencia',
  TmNotificationType.info: 'Información',
};

const Map<TmNotificationType, String> _notificationEn = {
  TmNotificationType.success: 'Success',
  TmNotificationType.error: 'Error',
  TmNotificationType.warning: 'Warning',
  TmNotificationType.info: 'Information',
};
