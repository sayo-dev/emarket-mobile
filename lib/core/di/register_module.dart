import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:local_auth/local_auth.dart';
import 'package:screenshot/screenshot.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class RegisterModule {
  @preResolve
  @lazySingleton
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage(
    aOptions: AndroidOptions(migrateOnAlgorithmChange: true),
  );

  @lazySingleton
  Dio get dio => Dio();

  @lazySingleton
  ScreenshotController get screenshotController => ScreenshotController();

  @lazySingleton
  LocalAuthentication get localAuth => LocalAuthentication();

}
