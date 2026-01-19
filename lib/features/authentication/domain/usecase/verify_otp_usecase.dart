import '../../../../core/injectable/configure_dependencies.dart';
import '../../../../core/model/base_response.dart';
import '../../data/model/setup_request.dart';
import '../../data/model/setup_response.dart';
import '../repositories/auth_repository.dart';

class VerifyOtpUseCase {
  Future<BaseResponse<SetupResponse>> verifyOtp(SetupRequest request) {
    return getIt<AuthRepository>().verifyOtp(request);
  }
}
