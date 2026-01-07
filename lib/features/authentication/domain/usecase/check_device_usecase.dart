import '../../../../core/injectable/configure_dependencies.dart';
import '../../../../core/model/base_response.dart';
import '../repositories/auth_repository.dart';

class CheckDeviceUseCase {
  Future<BaseResponse<dynamic>> call(String deviceId) {
    return getIt<AuthRepository>().checkDevice(deviceId);
  }
}
