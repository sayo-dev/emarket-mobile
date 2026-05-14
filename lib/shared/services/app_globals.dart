import 'package:flutter/material.dart';
import '../../core/db/local_storage.dart';
import '../../core/resources/configs/storage_keys.dart';

class AppGlobals {
  final LocalStorage _storage;

  AppGlobals(this._storage);

  ValueNotifier<String?> accessToken = ValueNotifier<String?>(null);
  ValueNotifier<String?> refreshToken = ValueNotifier<String?>(null);
  ValueNotifier<String?> userNotifier = ValueNotifier<String?>(null); // Simplified as String for now

  bool get isAuthenticated => accessToken.value != null;

  Future<void> init() async {
    accessToken.value = await _storage.readSecureString(StorageKeys.token);
    refreshToken.value = await _storage.readSecureString(StorageKeys.refreshToken);
    userNotifier.value = _storage.readString(StorageKeys.user);
  }

  Future<void> setToken({String? accessToken, String? refreshToken}) async {
    this.accessToken.value = accessToken;
    this.refreshToken.value = refreshToken;

    if (accessToken != null) {
      await _storage.writeSecureString(StorageKeys.token, accessToken);
    } else {
      await _storage.deleteSecure(StorageKeys.token);
    }

    if (refreshToken != null) {
      await _storage.writeSecureString(StorageKeys.refreshToken, refreshToken);
    } else {
      await _storage.deleteSecure(StorageKeys.refreshToken);
    }
  }

  void reset() {
    accessToken.value = null;
    refreshToken.value = null;
    userNotifier.value = null;
    _storage.clearAll();
  }
}
