
class SetupEntity {
  final String deviceId;
  final String userCode;
  final String otp;
  final String password;

  const SetupEntity({
    required this.deviceId,
    required this.userCode,
    this.otp = '',
    this.password = '',
  });
}
