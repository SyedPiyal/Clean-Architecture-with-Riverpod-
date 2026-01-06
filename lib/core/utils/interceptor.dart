import 'package:dio/dio.dart';

class CustomInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('🔥Request Url: ${options.uri}');
    print('🔥Request headers: ${options.headers}');
    print('🔥Request body: ${options.data}');
    print('🔥Query params: ${options.queryParameters}');

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('✅ Response: ${response.data}');
    print('✅ Status code: ${response.statusCode}');

    super.onResponse(response, handler);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    print('❌ Request failed with error: ${err.message}');
    print('❌Request URL: ${err.requestOptions.uri}');
    print('❌ Request headers: ${err.requestOptions.headers}');
    print('❌ Request body: ${err.requestOptions.data}');

    super.onError(err, handler);
  }
}
