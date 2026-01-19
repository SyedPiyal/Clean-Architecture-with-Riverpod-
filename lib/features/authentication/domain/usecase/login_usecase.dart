import '../../../../core/injectable/configure_dependencies.dart';
import '../../../../core/model/base_response.dart';
import '../../data/model/login_request.dart';
import '../../data/model/login_response.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  Future<BaseResponse<LoginResponse>> loginRequest(LoginRequest request) {
    return getIt<AuthRepository>().login(request);
  }
}
