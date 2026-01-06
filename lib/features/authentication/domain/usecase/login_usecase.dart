import '../entities/login_request.dart';
import '../../../../core/model/base_response.dart';
import '../repositories/auth_repository.dart';


class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<BaseResponseR> call(LoginRequest request) {
    return repository.login(request);
  }
}
