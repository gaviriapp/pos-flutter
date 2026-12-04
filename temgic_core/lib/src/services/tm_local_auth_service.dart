import 'package:local_auth/local_auth.dart';

import '../i18n/tm_messages.dart';

/// Biometric authentication helper.
///
/// This service is i18n-agnostic: it returns semantic [TmBiometricError]s and
/// the localized text is resolved through [TmMessages]. An app can pass its
/// own `reason` (already localized) to [authenticate].
class TmLocalAuthService {
  final LocalAuthentication auth;

  TmLocalAuthService(this.auth);

  Future<bool> _canAuthenticate() async => await auth.canCheckBiometrics || await auth.isDeviceSupported();

  /// Classifies the biometric method available on the device.
  Future<TmBiometricType> getAvailableBiometric() async {
    try {
      final available = await auth.getAvailableBiometrics();

      if (available.contains(BiometricType.fingerprint) || available.contains(BiometricType.strong)) {
        return TmBiometricType.fingerprint;
      }
      if (available.contains(BiometricType.face) || available.contains(BiometricType.weak)) {
        return TmBiometricType.face;
      }
      if (available.isNotEmpty) {
        return TmBiometricType.notAvailable;
      }
      if (await auth.canCheckBiometrics) {
        return TmBiometricType.notConfigured;
      }
      return TmBiometricType.noHardware;
    } catch (_) {
      return TmBiometricType.noHardware;
    }
  }

  /// Whether the device can perform biometric authentication.
  Future<bool> isBiometricAvailable() async {
    try {
      return await _canAuthenticate();
    } catch (_) {
      return false;
    }
  }

  /// Whether the device has any biometric enrolled.
  Future<bool> hasBiometricsEnrolled() async {
    try {
      final available = await auth.getAvailableBiometrics();
      return available.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  /// Runs biometric authentication.
  ///
  /// [reason] is shown by the OS; when omitted a localized default from
  /// [TmMessages.biometricReason] is used.
  Future<TmBiometricAuthResult> authenticate({String? reason}) async {
    try {
      if (!await _canAuthenticate()) {
        return const TmBiometricAuthResult(success: false, error: TmBiometricError.notAvailable);
      }

      final isAuthenticated = await auth.authenticate(
        localizedReason: reason ?? TmMessages.biometricReason(),
        biometricOnly: true,
      );

      return TmBiometricAuthResult(
        success: isAuthenticated,
        error: isAuthenticated ? null : TmBiometricError.authenticationFailed,
      );
    } on LocalAuthException catch (e) {
      return TmBiometricAuthResult(success: false, error: _mapError(e.code));
    } catch (_) {
      return const TmBiometricAuthResult(success: false, error: TmBiometricError.unknown);
    }
  }

  TmBiometricError _mapError(LocalAuthExceptionCode code) {
    switch (code) {
      case LocalAuthExceptionCode.noBiometricHardware:
        return TmBiometricError.noHardware;
      case LocalAuthExceptionCode.biometricHardwareTemporarilyUnavailable:
        return TmBiometricError.hardwareUnavailable;
      case LocalAuthExceptionCode.noBiometricsEnrolled:
        return TmBiometricError.notEnrolled;
      case LocalAuthExceptionCode.noCredentialsSet:
        return TmBiometricError.noCredentials;
      case LocalAuthExceptionCode.userCanceled:
        return TmBiometricError.userCanceled;
      case LocalAuthExceptionCode.systemCanceled:
        return TmBiometricError.systemCanceled;
      case LocalAuthExceptionCode.temporaryLockout:
        return TmBiometricError.temporaryLockout;
      case LocalAuthExceptionCode.biometricLockout:
        return TmBiometricError.lockout;
      case LocalAuthExceptionCode.authInProgress:
        return TmBiometricError.authInProgress;
      case LocalAuthExceptionCode.uiUnavailable:
        return TmBiometricError.uiUnavailable;
      case LocalAuthExceptionCode.timeout:
        return TmBiometricError.timeout;
      case LocalAuthExceptionCode.userRequestedFallback:
        return TmBiometricError.fallbackRequested;
      case LocalAuthExceptionCode.deviceError:
        return TmBiometricError.deviceError;
      case LocalAuthExceptionCode.unknownError:
        return TmBiometricError.unknown;
    }
  }
}

/// Result of a biometric authentication attempt.
class TmBiometricAuthResult {
  final bool success;
  final TmBiometricError? error;

  const TmBiometricAuthResult({required this.success, this.error});

  /// Localized, controlled error message (empty when [success] is true).
  String get errorMessage => error == null ? '' : TmMessages.biometric(error!);
}
