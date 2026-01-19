import 'package:dio/dio.dart';
import '../../../../core/injectable/configure_dependencies.dart';
import '../../../../core/network/network_service.dart';
import '../../domain/datasource/auth_remote_data_source.dart';
import '../../../../core/model/base_response.dart';
import '../../domain/share_pref/share_pref.dart';
import '../model/login_request.dart';
import '../model/login_response.dart';
import '../model/setup_request.dart';
import '../model/setup_response.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<BaseResponse<SetupResponse>> getOtp(SetupRequest request) async {
    try {
      final response = await getIt<NetworkService>().getOTP(request);
      return response;
    } catch (e) {
      if (e is DioException) {
        return _dioErrorResponse<SetupResponse>(e);
      } else {
        return BaseResponse<SetupResponse>(
          statusCode: 500,
          message: 'Unknown error occurred',
        );
      }
    }
  }

  @override
  Future<BaseResponse<SetupResponse>> changePassword(
    SetupRequest request,
  ) async {
    try {
      final response = await getIt<NetworkService>().changeAppPassword(request);
      return response;
    } catch (e) {
      if (e is DioException) {
        return _dioErrorResponse<SetupResponse>(e);
      } else {
        return BaseResponse<SetupResponse>(
          statusCode: 500,
          message: 'Unknown error occurred',
        );
      }
    }
  }

  @override
  Future<BaseResponse<SetupResponse>> checkDevice(String deviceId) {
    // TODO: implement checkDevice
    throw UnimplementedError();
  }

  @override
  Future<BaseResponse<LoginResponse>> login(LoginRequest request) async {
    try {
      final response = await getIt<NetworkService>().signIn(request);

      if (response.data != null && response.data!.accessToken != null) {
        await getIt<SharePrefer>().saveToken(response.data!.accessToken!);
      }

      return response;
    } on DioException catch (e) {
      return _dioErrorResponse<LoginResponse>(e);
    } catch (_) {
      return BaseResponse(statusCode: 500, message: 'Unknown error');
    }
  }

  @override
  Future<BaseResponse<SetupResponse>> verifyOtp(SetupRequest request) async {
    try {
      return await getIt<NetworkService>().verifyOTP(request);
    } on DioException catch (e) {
      return _dioErrorResponse<SetupResponse>(e);
    } catch (_) {
      return BaseResponse(statusCode: 500, message: 'Unknown error');
    }
  }
}

///
BaseResponse<T> _dioErrorResponse<T>(DioException e) {
  if (e.response?.data != null) {
    return BaseResponse<T>.fromJson(
      e.response!.data as Map<String, dynamic>, (_) => null,
    );
  }

  switch (e.response?.statusCode) {
    case 404:
      return BaseResponse<T>(statusCode: 404, message: 'Resource not found');
    case 500:
      return BaseResponse<T>(statusCode: 500, message: 'Server error');
    case 401:
      return BaseResponse<T>(statusCode: 401, message: 'Unauthorized');
    default:
      if (e.type == DioExceptionType.connectionTimeout) {
        return BaseResponse<T>(statusCode: 408, message: 'Connection timeout');
      }
      if (e.type == DioExceptionType.connectionError) {
        return BaseResponse<T>(statusCode: 503, message: 'No internet connection');
      }
      return BaseResponse<T>(statusCode: 500, message: 'Something went wrong');
  }
}

