import 'package:dio/dio.dart';
import '../configs/app_configs.dart';
import '../utils/interceptor.dart';
import 'auth_api_service.dart';

class DioClient {
  final Dio dio;
  final AuthApiService authApiService;

  DioClient(this.dio, this.authApiService);

  factory DioClient.create() {
    final apiUrl = AppConfig.baseUrls();

    final dio = Dio(
      BaseOptions(
        baseUrl: apiUrl.baseUrl,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    dio.interceptors.add(CustomInterceptor());
    final authApiService = AuthApiService(dio);
    return DioClient(dio, authApiService);
  }
}



