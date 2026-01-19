// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setup_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetupRequest _$SetupRequestFromJson(Map<String, dynamic> json) => SetupRequest(
  deviceId: json['DeviceId'] as String? ?? '',
  userCode: json['UserCode'] as String? ?? '',
  appVersion: json['AppVersion'] as String? ?? '',
  deviceModel: json['DEVICE_MODEL'] as String? ?? '',
  deviceOs: json['DEVICE_OS'] as String? ?? '',
  otp: json['OTP'] as String? ?? '0',
  password: json['Password'] as String? ?? '',
  imei: json['IMEI'] as String? ?? '',
);

Map<String, dynamic> _$SetupRequestToJson(SetupRequest instance) =>
    <String, dynamic>{
      'DeviceId': instance.deviceId,
      'UserCode': instance.userCode,
      'AppVersion': instance.appVersion,
      'DEVICE_MODEL': instance.deviceModel,
      'DEVICE_OS': instance.deviceOs,
      'OTP': instance.otp,
      'Password': instance.password,
      'IMEI': instance.imei,
    };
