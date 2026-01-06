import 'dart:async';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:rso_login/features/authentication/presentation/screen/create_password.dart';
import 'package:smart_auth/smart_auth.dart';
import '../../../../core/utils/api_result.dart';
import '../../../../core/model/base_response.dart';
import '../../domain/entities/setup_request.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_providers.dart';
import '../providers/auth_state.dart';

class OTPVerifyScreen extends ConsumerStatefulWidget {
  final String deviceId;
  final String userCode;

  const OTPVerifyScreen({
    super.key,
    required this.deviceId,
    required this.userCode,
  });

  @override
  ConsumerState<OTPVerifyScreen> createState() => _OTPVerifyScreenState();
}

class _OTPVerifyScreenState extends ConsumerState<OTPVerifyScreen> {
  TextEditingController textEditingController = TextEditingController();
  StreamController<ErrorAnimationType>? errorController;
  bool hasError = false;
  String currentText = "";
  final formKey = GlobalKey<FormState>();

  bool loading = false;
  bool _showTimer = false;
  Timer? _timer;
  int _start = 30; // Set the countdown to 30 seconds
  String _installationId = 'Unknown';
  final smartAuth = SmartAuth.instance;

  //firebase Instance ID Get Method
  Future<void> getInstallationId() async {
    String id;
    try {
      id = "123456";
    } on PlatformException {
      id = 'Failed to get installation id.';
    }
    setState(() {
      _installationId = id;
    });
  }

  @override
  void initState() {
    getInstallationId();
    errorController = StreamController<ErrorAnimationType>();
    startTimer(_start); // Start the timer with 30 seconds
    _showTimer = true;
    if (defaultTargetPlatform == TargetPlatform.android) {
      getAppSignature();
      userConsent();
    }
    super.initState();
  }

  void getAppSignature() async {
    final res = await smartAuth.getAppSignature();
    debugPrint('Signature: $res');
  }

  void userConsent() async {
    debugPrint('userConsent: ');
    final res = await smartAuth.getSmsWithUserConsentApi();
    userConsent();
    if (res.hasData) {
      final code = res.requireData.code;
      textEditingController.text = code ?? '';
      textEditingController.selection = TextSelection.fromPosition(
        TextPosition(offset: textEditingController.text.length),
      );
    } else {
      debugPrint('userConsent failed: $res');
    }
    debugPrint('userConsent: $res');
  }

  void startTimer(int start) {
    _start = start;
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(oneSec, (Timer timer) {
      if (_start == 0) {
        setState(() {
          _timer!.cancel();
          _showTimer = false;
        });
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  @override
  void dispose() {
    errorController!.close();
    if (_timer != null) {
      _timer!.cancel();
    }
    super.dispose();
  }

  /// Variables
  bool loader = false;
  Future<BaseResponseR<dynamic>>? _future;
  final deviceInfoPlugin = DeviceInfoPlugin();
  String _deviceName = '';
  String _deviceModel = '';
  String _osVersion = '';

  /// Verify OTP
  Future<void> _verifyOtp() async {
    if (!formKey.currentState!.validate()) return;

    final notifier = ref.read(authNotifierProvider.notifier);

    final result = await notifier.verifyOTP(
      SetupRequest(
        deviceId: widget.deviceId,
        userCode: widget.userCode,
        otp: textEditingController.text.trim(),
        appVersion: "10",
      ),
    );

    if (result.type == APIResultType.success) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CreatePasswordScreen(
            userCode: widget.userCode,
            deviceId: widget.deviceId,
          ),
        ),
      );
    } else {
      final errorMessage =
          result.message ?? "OTP verification failed. Please try again.";

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.close, size: 24),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text("Enter 6 Digit OTP"),
            SizedBox(height: 30),
            Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 20,
                ),
                child: PinCodeTextField(
                  controller: textEditingController,
                  length: 6,
                  onChanged: (value) {
                    setState(() {
                      currentText = value;
                    });
                  },
                  appContext: context,
                  keyboardType: TextInputType.number,
                  pinTheme: PinTheme(
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    shape: PinCodeFieldShape.circle,
                    fieldHeight: 50,
                    fieldWidth: 50,
                    errorBorderColor: Colors.red,
                    activeColor: Color(0xffDEDEDE),
                    selectedColor: Colors.blueGrey,
                    disabledColor: Colors.red,
                    inactiveColor: Color(0xffDEDEDE),
                    selectedFillColor: Colors.white,
                    inactiveFillColor: Colors.white,
                    activeFillColor: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            _showTimer
                ? Text(
                    'Time Remaining: $_start seconds',
                    style: TextStyle(fontSize: 16, color: Colors.red),
                  )
                : Text(
                    'OTP Expired',
                    style: TextStyle(fontSize: 16, color: Colors.red),
                  ),
            SizedBox(height: 16),
            FutureBuilder(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                return ElevatedButton(
                  onPressed:
                      _start == 0 || authState.status == AuthStatus.loading
                      ? null
                      : _verifyOtp,
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Color(0xFFFF7A00),
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: authState.status == AuthStatus.loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Verify OTP'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
