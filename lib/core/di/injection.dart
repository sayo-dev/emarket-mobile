import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'injection.config.dart';
import '../../shared/services/app_globals.dart';

final GetIt sl = GetIt.instance;

@InjectableInit(initializerName: 'init', preferRelativeImports: true)
Future<void> initDI() async {
  await sl.init();
  await sl<AppGlobals>().init();
}
