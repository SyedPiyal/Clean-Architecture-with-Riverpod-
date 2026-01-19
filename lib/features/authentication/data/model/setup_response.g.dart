// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setup_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetupResponse _$SetupResponseFromJson(Map<String, dynamic> json) =>
    SetupResponse(
      status: json['STATUS'] as bool? ?? false,
      usercode: json['USERCODE'] as String? ?? '',
      captureFingerprint: json['FP_CAPTURE_STATUS'] as bool? ?? false,
      loginWithFingerprint: json['LOGIN_WITH_FP'] as bool? ?? false,
      isEcVerificationRequired:
          json['IsEcVerificationRequired'] as bool? ?? false,
      finger1: json['Finger1'] as bool? ?? false,
      finger2: json['Finger2'] as bool? ?? false,
      finger3: json['Finger3'] as bool? ?? false,
      finger4: json['Finger4'] as bool? ?? false,
    );

Map<String, dynamic> _$SetupResponseToJson(SetupResponse instance) =>
    <String, dynamic>{
      'STATUS': instance.status,
      'USERCODE': instance.usercode,
      'FP_CAPTURE_STATUS': instance.captureFingerprint,
      'LOGIN_WITH_FP': instance.loginWithFingerprint,
      'IsEcVerificationRequired': instance.isEcVerificationRequired,
      'Finger1': instance.finger1,
      'Finger2': instance.finger2,
      'Finger3': instance.finger3,
      'Finger4': instance.finger4,
    };
