import 'package:dio/dio.dart';
import '../../../../core/network/auth_api_service.dart';
import '../../../../core/utils/share_pref_helper.dart';
import '../../domain/entities/login_response.dart';
import '../../../../core/model/base_response.dart';
import '../../domain/entities/login_request.dart';
import '../../domain/entities/setup_request.dart';
import '../../domain/entities/setup_response.dart';
import 'auth_remote_data_sorce.dart';


class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final AuthApiService authApiService;

  AuthRemoteDataSourceImpl(this.authApiService);

  @override
  Future<BaseResponseR<SetupResponse>> getOtp(SetupRequest request) async {
    try {
      final response = await authApiService.getOTP(request);
      return response;
    } catch (e) {
      if (e is DioException) {
        return _dioErrorResponse<SetupResponse>(e);
      } else {
        return BaseResponseR<SetupResponse>(
          statusCode: 500,
          message: 'Unknown error occurred',
        );
      }
    }
  }

  @override
  Future<BaseResponseR<SetupResponse>> changePassword(SetupRequest request) async{
    try {
      final response = await authApiService.changeAppPassword(request);
      return response;
    } catch (e) {
      if (e is DioException) {
        return _dioErrorResponse<SetupResponse>(e);
      } else {
        return BaseResponseR<SetupResponse>(
          statusCode: 500,
          message: 'Unknown error occurred',
        );
      }
    }
  }

  @override
  Future<BaseResponseR<SetupResponse>> checkDevice(String deviceId) {
    // TODO: implement checkDevice
    throw UnimplementedError();
  }

  @override
  Future<BaseResponseR<LoginResponse>> login(LoginRequest request) async{
    try {
      // return await authApiService.signIn(request);
      final response = await authApiService.signIn(request);

      if (response.data != null && response.data!.accessToken != null) {

        await SharedPreferencesHelper.saveUserToken(response.data!.accessToken!);
      }

      return response;
    } on DioException catch (e) {
      return _dioErrorResponse<LoginResponse>(e);
    } catch (_) {
      return BaseResponseR(
        statusCode: 500,
        message: 'Unknown error',
      );
    }
  }

  @override
  Future<BaseResponseR<SetupResponse>> verifyOtp(SetupRequest request) async{
    try {
      return await authApiService.verifyOTP(request);
    } on DioException catch (e) {
      return _dioErrorResponse<SetupResponse>(e);
    } catch (_) {
      return BaseResponseR(
        statusCode: 500,
        message: 'Unknown error',
      );
    }
  }
}

///
BaseResponseR<T> _dioErrorResponse<T>(DioException e) {
  if (e.response?.data != null) {
    return BaseResponseR<T>.fromJson(
      e.response!.data as Map<String, dynamic>,
          (_) => null,
    );
  }

  if (e.type == DioExceptionType.connectionTimeout) {
    return BaseResponseR<T>(statusCode: 408, message: 'Connection timeout');
  }

  if (e.type == DioExceptionType.connectionError) {
    return BaseResponseR<T>(statusCode: 503, message: 'No internet connection');
  }

  return BaseResponseR<T>(statusCode: 500, message: 'Something went wrong');
}