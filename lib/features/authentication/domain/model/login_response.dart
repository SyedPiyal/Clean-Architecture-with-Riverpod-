import 'dart:convert';

LoginResponse loginResponseFromJson(String str) =>
    LoginResponse.fromJson(json.decode(str));

class LoginResponse {
  String? accessToken;
  String? refreshToken;
  int? accessTokenExpireInMinutes;
  UserInformation? userInformation;

  LoginResponse({
    this.accessToken,
    this.refreshToken,
    this.accessTokenExpireInMinutes,
    this.userInformation,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        accessToken: json["accessToken"] ?? '',
        refreshToken: json["refreshToken"] ?? '',
        accessTokenExpireInMinutes: json["accessTokenExpireInMinutes"] ?? 0,
        userInformation: json["userInformation"] == null
            ? null
            : UserInformation.fromJson(json["userInformation"]),
      );
}

class UserInformation {
  int? appUserId;
  bool? status;
  int? userOtherId;
  String? userCode;
  String? userName;
  String? topUpNumber;
  bool? isVersionError;
  int? userType;
  double? errorId;
  bool? isUpdateAvailable;
  bool? isMandatory;
  String? downloadUrl;
  int forceFullyLogoutTime;
  String businessType;
  String ebUserTypeInitialName;
  bool isEBUser;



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
    this.businessType="B2C",
    this.ebUserTypeInitialName='',
    this.isEBUser=false
  });

  factory UserInformation.fromJson(Map<String, dynamic> json) =>
      UserInformation(
          appUserId: json["appUserId"] ?? 0,
          status: json["status"] ?? false,
          userOtherId: json["userOtherId"] ?? 0,
          userCode: json["userCode"] ?? '',
          userName: json["userName"] ?? '',
          topUpNumber: json["topUpNumber"] ?? '',
          isVersionError: json["isVersionError"] ?? false,
          userType: json["userType"] ?? 0,
          errorId: json["errorId"] ?? 0,
          isUpdateAvailable: json["isUpdateAvailable"] ?? false,
          isMandatory: json["isMandatory"] ?? false,
          downloadUrl: json["downloadUrl"] ?? '',
          forceFullyLogoutTime: json["forceLogoutTime"] ?? 0,
        isEBUser: json["isEBUser"] ?? false,
        businessType: json["businessType"] ?? 'B2C',
        ebUserTypeInitialName: json["ebUserTypeInitialName"] ?? '',
      );
}
