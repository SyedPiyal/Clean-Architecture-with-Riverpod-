import '../../../../core/model/base_response.dart';
import '../entities/setup_request.dart';
import '../repositories/auth_repository.dart';


class VerifyOtpUseCase {
  final AuthRepository repository;

  VerifyOtpUseCase(this.repository);

  Future<BaseResponseR> call(SetupRequest request) {
    return repository.verifyOtp(request);
  }
}
