import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/di/local_data_provider.dart';
import '../../../../core/di/network_provider.dart';
import '../../data/datasource/auth_remote_data_sorce.dart';
import '../../data/datasource/auth_remote_data_source_impl.dart';
import '../../data/repositories/auth_repo_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecase/change_password_usecase.dart';
import '../../domain/usecase/get_otp_usecase.dart';
import '../../domain/usecase/login_usecase.dart';
import '../../domain/usecase/verify_otp_usecase.dart';
import 'auth_notifier.dart';
import 'auth_state.dart';

@riverpod
final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final apiService = ref.read(authApiServiceProvider);
  return AuthRemoteDataSourceImpl(apiService);
});

@riverpod
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.read(authRemoteDataSourceProvider));
});

@riverpod
final getOtpUseCaseProvider = Provider(
  (ref) => GetOtpUseCase(ref.read(authRepositoryProvider)),
);

@riverpod
final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(
    ref.read(getOtpUseCaseProvider),
    ref.read(verifyOtpUseCaseProvider),
    ref.read(changePasswordUseCaseProvider),
    ref.read(loginUseCaseProvider),
    ref.read(authLocalDataSourceProvider),
  ),
);

@riverpod
final verifyOtpUseCaseProvider = Provider(
  (ref) => VerifyOtpUseCase(ref.read(authRepositoryProvider)),
);

@riverpod
final changePasswordUseCaseProvider = Provider(
  (ref) => ChangePasswordUseCase(ref.read(authRepositoryProvider)),
);

@riverpod
final loginUseCaseProvider = Provider(
  (ref) => LoginUseCase(ref.read(authRepositoryProvider)),
);
