import 'package:json_annotation/json_annotation.dart';

part 'login_request.g.dart';

@JsonSerializable()
class LoginRequest {
  LoginRequest({
    this.deviceId = '',
    this.password = '',
    this.userCode = '',
    this.secondaryUserCode = '',
    this.deviceNotificationToken = '',
    this.version = '',
  });

  @JsonKey(name: 'deviceid')
  final String deviceId;

  final String password;

  @JsonKey(name: 'userLogin')
  final String userCode;

  final String secondaryUserCode;
  final String deviceNotificationToken;
  final String version;

  factory LoginRequest.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}
