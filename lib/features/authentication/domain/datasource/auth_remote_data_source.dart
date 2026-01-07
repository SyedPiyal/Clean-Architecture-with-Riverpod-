import '../../../../core/model/base_response.dart';
import '../model/login_request.dart';
import '../model/login_response.dart';
import '../model/setup_request.dart';
import '../model/setup_response.dart';

abstract class AuthRemoteDataSource {
  Future<BaseResponse<SetupResponse>> getOtp(SetupRequest request);

  Future<BaseResponse<SetupResponse>> verifyOtp(SetupRequest request);

  Future<BaseResponse<SetupResponse>> changePassword(SetupRequest request);

  Future<BaseResponse<SetupResponse>> checkDevice(String deviceId);

  Future<BaseResponse<LoginResponse>> login(LoginRequest request);
}
