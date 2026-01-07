

class SetupResponse {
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

  bool status;
  String usercode;
  bool captureFingerprint;
  bool loginWithFingerprint;
  bool isEcVerificationRequired;
  bool finger1;
  bool finger2;
  bool finger3;
  bool finger4;

  factory SetupResponse.fromJson(Map<String, dynamic> json) => SetupResponse(
      status: json["STATUS"] ?? false,
      usercode: json["USERCODE"] ?? '',
      captureFingerprint: json["FP_CAPTURE_STATUS"] ?? false,
      loginWithFingerprint: json["LOGIN_WITH_FP"] ?? false,
      isEcVerificationRequired: json["IsEcVerificationRequired"] ?? false,
      finger1: json["Finger1"] ?? false,
      finger2: json["Finger2"] ?? false,
      finger3: json["Finger3"] ?? false,
      finger4: json["Finger4"] ?? false);
}
