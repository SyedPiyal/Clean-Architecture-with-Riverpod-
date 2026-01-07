import 'package:dio/dio.dart';
import '../configs/app_configs.dart';
import '../injectable/configure_dependencies.dart';
import '../network/network_service.dart';
import '../utils/interceptor.dart';

Future<void> registerApiServices() async {
  getIt.registerLazySingleton<NetworkService>(
    () => NetworkService(
      Dio(
        BaseOptions(
          contentType: "application/json",
          baseUrl: AppConfig.baseUrl,
        ),
      )..interceptors.add(CustomInterceptor()),
    ),
  );
}
