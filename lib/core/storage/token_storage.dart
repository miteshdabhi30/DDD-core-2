import 'secure_storage.dart';
import 'storage_keys.dart';

class TokenStorage {
  final SecureStorage _storage;

  TokenStorage(this._storage);

  Future<void> saveAccessToken(String token) {
    return _storage.write(StorageKeys.accessToken, token);
  }

  Future<void> saveRefreshToken(String token) {
    return _storage.write(StorageKeys.refreshToken, token);
  }

  Future<String?> getAccessToken() {
    return _storage.read(StorageKeys.accessToken);
  }

  Future<String?> getRefreshToken() {
    return _storage.read(StorageKeys.refreshToken);
  }

  Future<void> clear() {
    return _storage.deleteAll();
  }
}
