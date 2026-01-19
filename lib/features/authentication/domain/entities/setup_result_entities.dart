class SetupResult {
  final bool isSuccess;
  final bool captureFingerprint;
  final bool loginWithFingerprint;

  const SetupResult({
    required this.isSuccess,
    required this.captureFingerprint,
    required this.loginWithFingerprint,
  });
}
