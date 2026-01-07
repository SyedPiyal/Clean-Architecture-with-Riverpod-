import '../../../../core/utils/enum/auth_state.dart';
import '../../domain/model/setup_response.dart';


class AuthState {
  final AuthStatus status;
  final String? error;
  final SetupResponse? deviceResponse;

  const AuthState({
    this.status = AuthStatus.initial,
    this.error,
    this.deviceResponse,
  });

  AuthState copyWith({
    AuthStatus? status,
    String? error,
    SetupResponse? deviceResponse,
  }) {
    return AuthState(
      status: status ?? this.status,
      error: error,
      deviceResponse: deviceResponse ?? this.deviceResponse,
    );
  }
}
