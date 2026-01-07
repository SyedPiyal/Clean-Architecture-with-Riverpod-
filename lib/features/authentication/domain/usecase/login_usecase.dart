import 'package:rso_login/features/authentication/domain/model/login_response.dart';

import '../../../../core/injectable/configure_dependencies.dart';
import '../../../../core/model/base_response.dart';
import '../model/login_request.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  Future<BaseResponse<LoginResponse>> call(LoginRequest request) {
    return getIt<AuthRepository>().login(request);
  }
}
