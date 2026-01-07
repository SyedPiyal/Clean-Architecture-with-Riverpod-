import 'dart:core';

class SetupRequest {
  SetupRequest({
    this.deviceId = '',
    this.userCode = '',
    this.appVersion = '',
    this.deviceModel = '',
    this.deviceOs = '',
    this.otp = '0',
    this.password = '',
  });

  String deviceId;
  String userCode;
  String appVersion;
  String deviceModel;
  String deviceOs;
  String otp;
  String password;

  factory SetupRequest.fromJson(Map<String, dynamic> json) => SetupRequest(
    deviceId: json["DeviceId"] == null ? null : json["DeviceId"],
    userCode: json["UserCode"] == null ? null : json["UserCode"],
    appVersion: json["AppVersion"] == null ? null : json["AppVersion"],
    deviceModel: json["DEVICE_MODEL"] == null ? null : json["DEVICE_MODEL"],
    deviceOs: json["DEVICE_OS"] == null ? null : json["DEVICE_OS"],
    otp: json["OTP"] == null ? null : json["OTP"],
    password: json["Password"] == null ? null : json["Password"],
  );

  Map<String, dynamic> toJson() => {
    "DeviceId": deviceId == null ? '' : deviceId,
    "UserCode": userCode == null ? '' : userCode,
    "AppVersion": appVersion == null ? '' : appVersion,
    "DEVICE_MODEL": deviceModel == null ? '' : deviceModel,
    "DEVICE_OS": deviceOs == null ? '' : deviceOs,
    "OTP": otp == null ? '0.0' : otp,
    "IMEI": "",
    "Password": password == null ? '0' : password,
  };
}
