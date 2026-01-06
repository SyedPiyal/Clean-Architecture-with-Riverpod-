import '../../domain/repositories/auth_repository.dart';
import '../datasource/auth_remote_data_sorce.dart';
import '../../domain/entities/login_request.dart';
import '../../../../core/model/base_response.dart';
import '../../domain/entities/setup_request.dart';


class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<BaseResponseR> getOtp(SetupRequest request) {
    return remote.getOtp(request);
  }

  @override
  Future<BaseResponseR> verifyOtp(SetupRequest request) {
    return remote.verifyOtp(request);
  }

  @override
  Future<BaseResponseR> changePassword(SetupRequest request) {
    return remote.changePassword(request);
  }

  @override
  Future<BaseResponseR> checkDevice(String deviceId) {
    return remote.checkDevice(deviceId);
  }

  @override
  Future<BaseResponseR> login(LoginRequest request) {
    return remote.login(request);
  }
}

