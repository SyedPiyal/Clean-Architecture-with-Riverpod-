import '../../../../core/model/base_response.dart';
import '../entities/setup_request.dart';
import '../repositories/auth_repository.dart';


class ChangePasswordUseCase {
  final AuthRepository repository;

  ChangePasswordUseCase(this.repository);

  Future<BaseResponseR> call(SetupRequest request) {
    return repository.changePassword(request);
  }
}

