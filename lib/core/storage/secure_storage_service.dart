import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../constants/storage_keys.dart';

/// Provider for secure token storage.
final secureStorageProvider = Provider<SecureStorageService>(
  (ref) => SecureStorageService(const FlutterSecureStorage()),
);

/// Wraps [FlutterSecureStorage] for auth token persistence.
class SecureStorageService {
  const SecureStorageService(this._storage);

  final FlutterSecureStorage _storage;

  Future<void> saveAccessToken(String token) {
    return _storage.write(key: StorageKeys.accessToken, value: token);
  }

  Future<String?> getAccessToken() {
    return _storage.read(key: StorageKeys.accessToken);
  }

  Future<void> deleteAccessToken() {
    return _storage.delete(key: StorageKeys.accessToken);
  }

  Future<void> saveSignupToken(String token) {
    return _storage.write(key: StorageKeys.signupToken, value: token);
  }

  Future<String?> getSignupToken() {
    return _storage.read(key: StorageKeys.signupToken);
  }

  Future<void> deleteSignupToken() {
    return _storage.delete(key: StorageKeys.signupToken);
  }

  Future<void> clearAllTokens() async {
    await Future.wait([
      deleteAccessToken(),
      deleteSignupToken(),
    ]);
  }

  Future<bool> hasAccessToken() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }
}
