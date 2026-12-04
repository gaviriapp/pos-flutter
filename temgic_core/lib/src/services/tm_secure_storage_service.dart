import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Secure key-value storage (Keychain on iOS, Keystore on Android).
///
/// Use it for sensitive data such as tokens or device identifiers.
class TmSecureStorageService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage(
    iOptions: IOSOptions(accessibility: KeychainAccessibility.unlocked_this_device),
  );

  Future<void> write(String key, String value) => _storage.write(key: key, value: value);

  Future<String?> read(String key) => _storage.read(key: key);

  Future<void> delete(String key) => _storage.delete(key: key);
}
