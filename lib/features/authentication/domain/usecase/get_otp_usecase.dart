import '../../../../core/model/base_response.dart';
import '../entities/setup_request.dart';
import '../repositories/auth_repository.dart';


class GetOtpUseCase {
  final AuthRepository repository;

  GetOtpUseCase(this.repository);

  Future<BaseResponseR> call(SetupRequest request) {
    return repository.getOtp(request);
  }
}
