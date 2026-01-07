import 'package:rso_login/features/authentication/domain/model/login_response.dart';

import '../../../../core/model/base_response.dart';
import '../model/login_request.dart';
import '../model/setup_request.dart';
import '../model/setup_response.dart';

abstract class AuthRepository {
  Future<BaseResponse<SetupResponse>> getOtp(SetupRequest request);
  Future<BaseResponse<SetupResponse>> verifyOtp(SetupRequest request);
  Future<BaseResponse<SetupResponse>> changePassword(SetupRequest request);
  Future<BaseResponse> checkDevice(String deviceId);
  Future<BaseResponse<LoginResponse>> login(LoginRequest request);
}
