import 'package:flutter_riverpod/legacy.dart';
import 'package:rso_login/features/authentication/domain/entities/login_request.dart';
import 'package:rso_login/features/authentication/domain/usecase/change_password_usecase.dart';
import 'package:rso_login/features/authentication/domain/usecase/login_usecase.dart';
import '../../../../core/local/auth_local_data_source.dart';
import '../../../../core/utils/api_result.dart';
import '../../../../core/utils/share_pref_helper.dart';
import '../../../../core/model/base_response.dart';
import '../../domain/entities/setup_request.dart';
import '../../domain/entities/setup_response.dart';
import '../../domain/usecase/get_otp_usecase.dart';
import '../../domain/usecase/verify_otp_usecase.dart';
import 'auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  final GetOtpUseCase getOtp;
  final VerifyOtpUseCase verifyOtp;
  final ChangePasswordUseCase changePassword;
  final LoginUseCase loginUseCase;
  final AuthLocalDataSource local;

  AuthNotifier(
    this.getOtp,
    this.verifyOtp,
    this.changePassword,
    this.loginUseCase,
    this.local,
  ) : super(const AuthState());

  Future<BaseResponseR> requestOtp(SetupRequest request) async {
    state = state.copyWith(status: AuthStatus.loading);

    final result = await getOtp(request);

    state = result.type == APIResultType.success
        ? state.copyWith(status: AuthStatus.success)
        : state.copyWith(status: AuthStatus.error, error: result.error);

    return result;
  }

  Future<BaseResponseR> verifyOTP(SetupRequest request) async {
    state = state.copyWith(status: AuthStatus.loading);

    final result = await verifyOtp(request);

    if (result.type == APIResultType.success) {
      state = state.copyWith(
        status: AuthStatus.success,
        deviceResponse: result.data,
      );
    } else {
      state = state.copyWith(status: AuthStatus.error, error: result.error);
    }

    return result;
  }

  Future<BaseResponseR> changePasswordReq(SetupRequest request) async {
    state = state.copyWith(status: AuthStatus.loading);

    final result = await changePassword(request);

    state = result.type == APIResultType.success
        ? state.copyWith(status: AuthStatus.success)
        : state.copyWith(status: AuthStatus.error, error: result.error);

    return result;
  }

  Future<BaseResponseR> loginReg(LoginRequest request) async {
    state = state.copyWith(status: AuthStatus.loading);

    final result = await loginUseCase(request);
    if (result.type == APIResultType.success) {
      final loginResponse = result.data;
      if (loginResponse != null && loginResponse.accessToken != null) {
        await SharedPreferencesHelper.saveUserToken(loginResponse.accessToken!);
      }
      state = state.copyWith(status: AuthStatus.success);
    } else {
      state = state.copyWith(status: AuthStatus.error, error: result.error);
    }

    return result;
  }

  Future<bool> isLoggedIn() async {
    final token = await local.getToken();
    return token != null && token.isNotEmpty;
  }

  /// Logout method
  Future<void> logout() async {
    await SharedPreferencesHelper.removeUserToken();
    state = state.copyWith(status: AuthStatus.initial);
  }
}
