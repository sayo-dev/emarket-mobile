import 'package:flutter/material.dart';
import 'app.dart';
import 'core/di/injection.dart';
import 'shared/services/app_globals.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDI();
  await sl<AppGlobals>().init();
  runApp(const App());
}
