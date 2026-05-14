import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../shared/services/navigation_service.dart';
import '../../shared/services/app_globals.dart';
import '../db/local_storage.dart';

final GetIt sl = GetIt.instance;

Future<void> initDI() async {
  // Services
  sl.registerLazySingleton<NavigationService>(() => NavigationService());

  // Storage
  final sharedPreferences = await SharedPreferences.getInstance();
  const secureStorage = FlutterSecureStorage();

  sl.registerLazySingleton<LocalStorage>(
    () => LocalStorage(sharedPreferences, secureStorage),
  );

  // Globals
  sl.registerLazySingleton<AppGlobals>(() => AppGlobals(sl<LocalStorage>()));

  // Theme Mode Notifier
  sl.registerLazySingleton<ValueNotifier<ThemeMode>>(
    () => ValueNotifier<ThemeMode>(ThemeMode.light),
  );
}
