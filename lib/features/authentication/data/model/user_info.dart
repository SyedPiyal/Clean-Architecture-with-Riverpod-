import 'package:json_annotation/json_annotation.dart';

part 'user_info.g.dart';

@JsonSerializable()
class UserInformation {
  final int? appUserId;
  final bool? status;
  final int? userOtherId;
  final String? userCode;
  final String? userName;
  final String? topUpNumber;
  final bool? isVersionError;
  final int? userType;
  final double? errorId;
  final bool? isUpdateAvailable;
  final bool? isMandatory;
  final String? downloadUrl;

  @JsonKey(name: 'forceLogoutTime', defaultValue: 0)
  final int forceFullyLogoutTime;

  @JsonKey(defaultValue: 'B2C')
  final String businessType;

  @JsonKey(defaultValue: '')
  final String ebUserTypeInitialName;

  @JsonKey(defaultValue: false)
  final bool isEBUser;

  UserInformation({
    this.appUserId,
    this.status,
    this.userOtherId,
    this.userCode,
    this.userName,
    this.topUpNumber,
    this.isVersionError,
    this.userType,
    this.errorId,
    this.isUpdateAvailable,
    this.isMandatory,
    this.downloadUrl,
    this.forceFullyLogoutTime = 0,
    this.businessType = 'B2C',
    this.ebUserTypeInitialName = '',
    this.isEBUser = false,
  });

  factory UserInformation.fromJson(Map<String, dynamic> json) =>
      _$UserInformationFromJson(json);

  Map<String, dynamic> toJson() => _$UserInformationToJson(this);
}
