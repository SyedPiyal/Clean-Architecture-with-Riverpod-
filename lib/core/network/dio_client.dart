import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../configs/app_configs.dart';

@LazySingleton()
class DioClient {
  final Dio dio;

  DioClient()
    : dio = Dio(
        BaseOptions(
          baseUrl: AppConfig.baseUrl,
          contentType: "application/json",
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ),
      );
}
