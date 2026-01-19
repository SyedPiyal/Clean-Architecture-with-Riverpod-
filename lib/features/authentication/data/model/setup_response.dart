import 'package:json_annotation/json_annotation.dart';

part 'setup_response.g.dart';

@JsonSerializable()
class SetupResponse {
  @JsonKey(name: 'STATUS', defaultValue: false)
  final bool status;

  @JsonKey(name: 'USERCODE', defaultValue: '')
  final String usercode;

  @JsonKey(name: 'FP_CAPTURE_STATUS', defaultValue: false)
  final bool captureFingerprint;

  @JsonKey(name: 'LOGIN_WITH_FP', defaultValue: false)
  final bool loginWithFingerprint;

  @JsonKey(name: 'IsEcVerificationRequired', defaultValue: false)
  final bool isEcVerificationRequired;

  @JsonKey(name: 'Finger1', defaultValue: false)
  final bool finger1;

  @JsonKey(name: 'Finger2', defaultValue: false)
  final bool finger2;

  @JsonKey(name: 'Finger3', defaultValue: false)
  final bool finger3;

  @JsonKey(name: 'Finger4', defaultValue: false)
  final bool finger4;

  SetupResponse({
    this.status = false,
    this.usercode = '',
    this.captureFingerprint = false,
    this.loginWithFingerprint = false,
    this.isEcVerificationRequired = false,
    this.finger1 = false,
    this.finger2 = false,
    this.finger3 = false,
    this.finger4 = false,
  });

  factory SetupResponse.fromJson(Map<String, dynamic> json) =>
      _$SetupResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SetupResponseToJson(this);
}
