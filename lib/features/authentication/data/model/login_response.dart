import 'package:json_annotation/json_annotation.dart';
import 'package:rso_login/features/authentication/data/model/user_info.dart';

part 'login_response.g.dart';

@JsonSerializable()
class LoginResponse {
  final String? accessToken;
  final String? refreshToken;
  final int? accessTokenExpireInMinutes;
  final UserInformation? userInformation;

  LoginResponse({
    this.accessToken,
    this.refreshToken,
    this.accessTokenExpireInMinutes,
    this.userInformation,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
}


