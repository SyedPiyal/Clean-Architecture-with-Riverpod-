import 'package:rso_login/features/authentication/domain/model/setup_response.dart';

import '../../../../core/injectable/configure_dependencies.dart';
import '../../../../core/model/base_response.dart';
import '../model/setup_request.dart';
import '../repositories/auth_repository.dart';


class GetOtpUseCase {

  Future<BaseResponse<SetupResponse>> call(SetupRequest request) {
    return getIt<AuthRepository>().getOtp(request);
  }
}
