import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../features/authentication/domain/model/login_request.dart';
import '../../features/authentication/domain/model/login_response.dart';
import '../../features/authentication/domain/model/setup_request.dart';
import '../../features/authentication/domain/model/setup_response.dart';
import '../model/base_response.dart';

part 'network_service.g.dart';

@RestApi()
abstract class NetworkService {
  factory NetworkService(Dio dio, {String baseUrl}) = _NetworkService;

  @POST("v901/UsersAuthentication/CheckDeviceUserStatus")
  Future<BaseResponse<SetupResponse>> getOTP(@Body() SetupRequest setupRequest);

  @POST("v9/UsersAuthentication/CheckUserDeviceOTP")
  Future<BaseResponse<SetupResponse>> verifyOTP(
    @Body() SetupRequest setupRequest,
  );

  @POST("v9/UsersAuthentication/ChangeAppPassword")
  Future<BaseResponse<SetupResponse>> changeAppPassword(
    @Body() SetupRequest setupRequest,
  );

  @POST("v901/account/Login")
  Future<BaseResponse<LoginResponse>> signIn(
    @Body() LoginRequest signInRequest,
  );
}
