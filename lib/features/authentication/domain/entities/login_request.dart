
class LoginRequest {
  LoginRequest({
    this.deviceId = '',
    this.password = '',
    this.userCode = '',
    this.secondaryUserCode = '',
    this.deviceNotificationToken = '',
    this.version = '',
  });

  String deviceId;
  String password;
  String userCode;
  String secondaryUserCode;
  String deviceNotificationToken;
  String version;

  Map<String, dynamic> toJson() => {
        "deviceid": deviceId ?? '',
        "password": password ?? '',
        "userLogin": userCode ?? '',
        "secondaryUserCode": secondaryUserCode ?? '',
        "deviceNotificationToken": deviceNotificationToken ?? '',
        "version": version ?? '',
      };
}
