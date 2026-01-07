

import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:rso_login/core/injectable/configure_dependencies.config.dart';
import '../di/register_api_services.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> configureDependencies() async {
  getIt.init();
  await registerApiServices();

}