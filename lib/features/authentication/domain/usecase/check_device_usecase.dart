import '../../../../core/model/base_response.dart';
import '../repositories/auth_repository.dart';

class CheckDeviceUseCase {
  final AuthRepository repository;

  CheckDeviceUseCase(this.repository);

  Future<BaseResponseR<dynamic>> call(String deviceId) {
    return repository.checkDevice(deviceId);
  }
}

