import 'package:dio/dio.dart';
import 'package:rso_login/features/authentication/data/datasource_impl/auth_remote_data_source_impl.dart';
import 'package:rso_login/features/authentication/data/repositories_impl/auth_repo_impl.dart';
import 'package:rso_login/features/authentication/domain/datasource/auth_remote_data_source.dart';
import 'package:rso_login/features/authentication/domain/repositories/auth_repository.dart';
import 'package:rso_login/features/authentication/domain/usecase/change_password_usecase.dart';
import 'package:rso_login/features/authentication/domain/usecase/get_otp_usecase.dart';
import 'package:rso_login/features/authentication/domain/usecase/login_usecase.dart';
import 'package:rso_login/features/authentication/domain/usecase/verify_otp_usecase.dart';
import '../../features/authentication/data/share_pref_impl/share_pref_impl.dart';
import '../../features/authentication/domain/share_pref/share_pref.dart';
import '../configs/app_configs.dart';
import '../injectable/configure_dependencies.dart';
import '../network/network_service.dart';
import '../utils/interceptor.dart';

Future<void> registerDependencies() async {
  getIt.registerLazySingleton<NetworkService>(
    () => NetworkService(
      Dio(
        BaseOptions(
          contentType: "application/json",
          baseUrl: AppConfig.baseUrl,
        ),
      )..interceptors.add(CustomInterceptor()),
    ),
  );

  getIt.registerLazySingleton<SharePrefer>(() => SharePreferImpl());

  getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl());

  getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl());

  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );

  getIt.registerLazySingleton<GetOtpUseCase>(() => GetOtpUseCase());

  getIt.registerLazySingleton<VerifyOtpUseCase>(() => VerifyOtpUseCase());

  getIt.registerLazySingleton<ChangePasswordUseCase>(
    () => ChangePasswordUseCase(),
  );
  getIt.registerLazySingleton<LoginUseCase>(() => LoginUseCase());
}
