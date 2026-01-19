import 'package:rso_login/features/authentication/domain/usecase/change_password_usecase.dart';
import 'package:rso_login/features/authentication/domain/usecase/get_otp_usecase.dart';
import 'package:rso_login/features/authentication/domain/usecase/login_usecase.dart';
import 'package:rso_login/features/authentication/domain/usecase/verify_otp_usecase.dart';
import '../../../../core/injectable/configure_dependencies.dart';
import '../../../../core/utils/enum/auth_state.dart';
import '../../data/model/login_request.dart';
import '../../data/model/login_response.dart';
import '../../data/model/setup_request.dart';
import '../../data/model/setup_response.dart';
import '../../domain/share_pref/share_pref.dart';
import '../../../../core/utils/enum/api_result.dart';
import '../../../../core/model/base_response.dart';
import 'auth_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_notifier.g.dart';

@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier {
  @override
  AuthState build() {
    return const AuthState(status: AuthStatus.initial);
  }

  /// Request OTP
  Future<BaseResponse<SetupResponse>> requestOtp({
    required SetupRequest request,
  }) async {
    state = state.copyWith(status: AuthStatus.loading);

    final result = await getIt.get<GetOtpUseCase>().requestOtp(request);

    state = result.type == APIResultType.success
        ? state.copyWith(status: AuthStatus.success)
        : state.copyWith(status: AuthStatus.error, error: result.error);

    return result;
  }

  /// Verify OTP
  Future<BaseResponse<SetupResponse>> verifyOtp({
    required SetupRequest request,
  }) async {
    state = state.copyWith(status: AuthStatus.loading);

    final result = await getIt.get<VerifyOtpUseCase>().verifyOtp(request);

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

  /// Change password
  Future<BaseResponse<SetupResponse>> changePassword({
    required SetupRequest request,
  }) async {
    state = state.copyWith(status: AuthStatus.loading);

    final result = await getIt.get<ChangePasswordUseCase>().changePassword(
      request,
    );

    state = result.type == APIResultType.success
        ? state.copyWith(status: AuthStatus.success)
        : state.copyWith(status: AuthStatus.error, error: result.error);

    return result;
  }

  /// Login
  Future<BaseResponse<LoginResponse>> login({
    required LoginRequest request,
  }) async {
    state = state.copyWith(status: AuthStatus.loading);

    final result = await getIt.get<LoginUseCase>().loginRequest(request);

    if (result.type == APIResultType.success) {
      final loginResponse = result.data;
      if (loginResponse != null && loginResponse.accessToken != null) {
        await getIt.get<SharePrefer>().saveToken(loginResponse.accessToken!);
      }
      state = state.copyWith(status: AuthStatus.success);
    } else {
      state = state.copyWith(status: AuthStatus.error, error: result.error);
    }

    return result;
  }

  /// Check if user is logged in
  Future<bool> isLoggedIn() async {
    final token = await getIt.get<SharePrefer>().getToken();
    return token != null && token.isNotEmpty;
  }
}

/// Flow
///Notifier → UseCase → repository → datasource
