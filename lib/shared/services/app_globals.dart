import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import '../../core/db/local_storage.dart';
import '../../core/resources/configs/storage_keys.dart';
import '../../features/profile/data/models/user_profile_response.dart';
import 'dart:convert';

@lazySingleton
class AppGlobals {
  final LocalStorage _storage;

  AppGlobals(this._storage);

  ValueNotifier<String?> accessToken = ValueNotifier<String?>(null);
  ValueNotifier<String?> refreshToken = ValueNotifier<String?>(null);
  ValueNotifier<UserProfileResponse?> userNotifier =
      ValueNotifier<UserProfileResponse?>(null);
  ValueNotifier<String?> accountType = ValueNotifier<String?>(null);
  ValueNotifier<ThemeMode> themeMode = ValueNotifier<ThemeMode>(
    ThemeMode.light,
  );

  bool get isAuthenticated => accessToken.value != null;

  bool get isAdmin => accountType.value == 'PLATFORM_ADMIN';

  bool get isVendor =>
      accountType.value == 'VENDOR_ADMIN' ||
      accountType.value == 'VENDOR_STAFF';

  Future<void> init() async {
    accessToken.value = await _storage.readSecureString(StorageKeys.token);
    refreshToken.value = await _storage.readSecureString(
      StorageKeys.refreshToken,
    );
    final userStr = _storage.readString(StorageKeys.user);
    if (userStr != null) {
      try {
        userNotifier.value = UserProfileResponse.fromJson(jsonDecode(userStr));
      } catch (e) {
        // Handle malformed JSON
        userNotifier.value = null;
      }
    }
    accountType.value = _storage.readString('accountType');
    
    final themeStr = _storage.readString('themeMode');
    if (themeStr != null) {
      themeMode.value = themeStr == 'dark' ? ThemeMode.dark : ThemeMode.light;
    }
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

  Future<void> setAccountType(String? type) async {
    accountType.value = type;
    if (type != null) {
      await _storage.writeString('accountType', type);
    } else {
      await _storage.delete('accountType');
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    themeMode.value = mode;
    await _storage.writeString('themeMode', mode == ThemeMode.dark ? 'dark' : 'light');
  }

  Future<void> setUser(UserProfileResponse? user) async {
    userNotifier.value = user;
    if (user != null) {
      await _storage.writeString(StorageKeys.user, jsonEncode(user.toJson()));
    } else {
      await _storage.delete(StorageKeys.user);
    }
  }

  void reset() {
    accessToken.value = null;
    refreshToken.value = null;
    userNotifier.value = null;
    _storage.clearAll();
  }
}
