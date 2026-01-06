import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../network/auth_api_service.dart';
import '../network/dio_client.dart';

final dioProvider = Provider<Dio>((ref) {
  return DioClient.create().dio;
});

final authApiServiceProvider = Provider<AuthApiService>((ref) {
  final dio = ref.read(dioProvider);
  return AuthApiService(dio);
});
