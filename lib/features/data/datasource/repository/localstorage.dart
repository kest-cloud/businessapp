import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class LocalStorage {
  Future<void> saveSecureString({required String key, String? value});
  Future<String?> getSecureString({required String key});
}

class LocalStorageImpl extends LocalStorage {
  LocalStorageImpl({required this.secureStorage});

  final FlutterSecureStorage secureStorage;

  @override
  Future<void> saveSecureString({required String key, String? value}) async {
    await secureStorage.write(key: key, value: value);
  }

  @override
  Future<String?> getSecureString({required String key}) async {
    return await secureStorage.read(key: key);
  }
}
