import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../features/authentication/domain/entities/login_response.dart';
import '../model/base_response.dart';
import '../../features/authentication/domain/entities/login_request.dart';
import '../../features/authentication/domain/entities/setup_request.dart';
import '../../features/authentication/domain/entities/setup_response.dart';

part 'auth_api_service.g.dart';

@RestApi()
abstract class AuthApiService {
  factory AuthApiService(Dio dio, {String baseUrl}) = _AuthApiService;

  @POST("v901/UsersAuthentication/CheckDeviceUserStatus")
  Future<BaseResponseR<SetupResponse>> getOTP(
    @Body() SetupRequest setupRequest,
  );

  @POST("v9/UsersAuthentication/CheckUserDeviceOTP")
  Future<BaseResponseR<SetupResponse>> verifyOTP(
    @Body() SetupRequest setupRequest,
  );

  @POST("v9/UsersAuthentication/ChangeAppPassword")
  Future<BaseResponseR<SetupResponse>> changeAppPassword(
    @Body() SetupRequest setupRequest,
  );

  @POST("v901/account/Login")
  Future<BaseResponseR<LoginResponse>> signIn(
    @Body() LoginRequest signInRequest,
  );
}
