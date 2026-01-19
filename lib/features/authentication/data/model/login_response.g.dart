// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) =>
    LoginResponse(
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      accessTokenExpireInMinutes: (json['accessTokenExpireInMinutes'] as num?)
          ?.toInt(),
      userInformation: json['userInformation'] == null
          ? null
          : UserInformation.fromJson(
              json['userInformation'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$LoginResponseToJson(LoginResponse instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'accessTokenExpireInMinutes': instance.accessTokenExpireInMinutes,
      'userInformation': instance.userInformation,
    };
