import '../entities/login_request.dart';
import '../../../../core/model/base_response.dart';
import '../entities/setup_request.dart';

abstract class AuthRepository {
  Future<BaseResponseR> getOtp(SetupRequest request);
  Future<BaseResponseR> verifyOtp(SetupRequest request);
  Future<BaseResponseR> changePassword(SetupRequest request);
  Future<BaseResponseR> checkDevice(String deviceId);
  Future<BaseResponseR> login(LoginRequest request);
}
