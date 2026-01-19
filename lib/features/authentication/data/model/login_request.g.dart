// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) => LoginRequest(
  deviceId: json['deviceid'] as String? ?? '',
  password: json['password'] as String? ?? '',
  userCode: json['userLogin'] as String? ?? '',
  secondaryUserCode: json['secondaryUserCode'] as String? ?? '',
  deviceNotificationToken: json['deviceNotificationToken'] as String? ?? '',
  version: json['version'] as String? ?? '',
);

Map<String, dynamic> _$LoginRequestToJson(LoginRequest instance) =>
    <String, dynamic>{
      'deviceid': instance.deviceId,
      'password': instance.password,
      'userLogin': instance.userCode,
      'secondaryUserCode': instance.secondaryUserCode,
      'deviceNotificationToken': instance.deviceNotificationToken,
      'version': instance.version,
    };
