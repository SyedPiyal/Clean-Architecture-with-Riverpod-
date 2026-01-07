import 'package:rso_login/features/authentication/domain/model/login_response.dart';

import '../../../../core/injectable/configure_dependencies.dart';
import '../../domain/datasource/auth_remote_data_source.dart';
import '../../domain/model/login_request.dart';
import '../../domain/model/setup_request.dart';
import '../../domain/model/setup_response.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../../core/model/base_response.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<BaseResponse<SetupResponse>> getOtp(SetupRequest request) {
    return getIt<AuthRemoteDataSource>().getOtp(request);
  }

  @override
  Future<BaseResponse<SetupResponse>> verifyOtp(SetupRequest request) {
    return getIt<AuthRemoteDataSource>().verifyOtp(request);
  }

  @override
  Future<BaseResponse<SetupResponse>> changePassword(SetupRequest request) {
    return getIt<AuthRemoteDataSource>().changePassword(request);
  }

  @override
  Future<BaseResponse> checkDevice(String deviceId) {
    return getIt<AuthRemoteDataSource>().checkDevice(deviceId);
  }

  @override
  Future<BaseResponse<LoginResponse>> login(LoginRequest request) {
    return getIt<AuthRemoteDataSource>().login(request);
  }
}
