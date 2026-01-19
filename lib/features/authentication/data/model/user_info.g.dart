// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserInformation _$UserInformationFromJson(Map<String, dynamic> json) =>
    UserInformation(
      appUserId: (json['appUserId'] as num?)?.toInt(),
      status: json['status'] as bool?,
      userOtherId: (json['userOtherId'] as num?)?.toInt(),
      userCode: json['userCode'] as String?,
      userName: json['userName'] as String?,
      topUpNumber: json['topUpNumber'] as String?,
      isVersionError: json['isVersionError'] as bool?,
      userType: (json['userType'] as num?)?.toInt(),
      errorId: (json['errorId'] as num?)?.toDouble(),
      isUpdateAvailable: json['isUpdateAvailable'] as bool?,
      isMandatory: json['isMandatory'] as bool?,
      downloadUrl: json['downloadUrl'] as String?,
      forceFullyLogoutTime: (json['forceLogoutTime'] as num?)?.toInt() ?? 0,
      businessType: json['businessType'] as String? ?? 'B2C',
      ebUserTypeInitialName: json['ebUserTypeInitialName'] as String? ?? '',
      isEBUser: json['isEBUser'] as bool? ?? false,
    );

Map<String, dynamic> _$UserInformationToJson(UserInformation instance) =>
    <String, dynamic>{
      'appUserId': instance.appUserId,
      'status': instance.status,
      'userOtherId': instance.userOtherId,
      'userCode': instance.userCode,
      'userName': instance.userName,
      'topUpNumber': instance.topUpNumber,
      'isVersionError': instance.isVersionError,
      'userType': instance.userType,
      'errorId': instance.errorId,
      'isUpdateAvailable': instance.isUpdateAvailable,
      'isMandatory': instance.isMandatory,
      'downloadUrl': instance.downloadUrl,
      'forceLogoutTime': instance.forceFullyLogoutTime,
      'businessType': instance.businessType,
      'ebUserTypeInitialName': instance.ebUserTypeInitialName,
      'isEBUser': instance.isEBUser,
    };
