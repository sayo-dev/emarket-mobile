import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LocalStorage {
  final SharedPreferences _prefs;
  final FlutterSecureStorage _secure;

  LocalStorage(this._prefs, this._secure);

  Future<bool> writeBool(String key, bool value) => _prefs.setBool(key, value);

  bool? readBool(String key) => _prefs.getBool(key);

  Future<bool> writeString(String key, String value) =>
      _prefs.setString(key, value);

  String? readString(String key) => _prefs.getString(key);

  Future<void> writeSecureString(String key, String value) async {
    await _secure.write(key: key, value: value);
  }

  Future<String?> readSecureString(String key) async {
    return await _secure.read(key: key);
  }

  Future<void> deleteSecure(String key) async {
    await _secure.delete(key: key);
  }

  Future<void> delete(String key) async {
    await _prefs.remove(key);
  }

  Future<void> clearAll() async {
    await _prefs.clear();
    await _secure.deleteAll();
  }
}
