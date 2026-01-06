import '../../domain/entities/login_response.dart';
import '../../domain/entities/login_request.dart';
import '../../../../core/model/base_response.dart';
import '../../domain/entities/setup_request.dart';
import '../../domain/entities/setup_response.dart';

abstract class AuthRemoteDataSource {
  Future<BaseResponseR<SetupResponse>> getOtp(SetupRequest request);

  Future<BaseResponseR<SetupResponse>> verifyOtp(SetupRequest request);

  Future<BaseResponseR<SetupResponse>> changePassword(SetupRequest request);

  Future<BaseResponseR<SetupResponse>> checkDevice(String deviceId);

  Future<BaseResponseR<LoginResponse>> login(LoginRequest request);
}
