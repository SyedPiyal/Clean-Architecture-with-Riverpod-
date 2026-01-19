import 'package:json_annotation/json_annotation.dart';

part 'setup_request.g.dart';

@JsonSerializable()
class SetupRequest {
  @JsonKey(name: 'DeviceId', defaultValue: '')
  final String deviceId;

  @JsonKey(name: 'UserCode', defaultValue: '')
  final String userCode;

  @JsonKey(name: 'AppVersion', defaultValue: '')
  final String appVersion;

  @JsonKey(name: 'DEVICE_MODEL', defaultValue: '')
  final String deviceModel;

  @JsonKey(name: 'DEVICE_OS', defaultValue: '')
  final String deviceOs;

  @JsonKey(name: 'OTP', defaultValue: '0')
  final String otp;

  @JsonKey(name: 'Password', defaultValue: '')
  final String password;

  /// This field exists only in request JSON
  @JsonKey(name: 'IMEI', defaultValue: '')
  final String imei;

  SetupRequest({
    this.deviceId = '',
    this.userCode = '',
    this.appVersion = '',
    this.deviceModel = '',
    this.deviceOs = '',
    this.otp = '0',
    this.password = '',
    this.imei = '',
  });

  factory SetupRequest.fromJson(Map<String, dynamic> json) =>
      _$SetupRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SetupRequestToJson(this);
}
