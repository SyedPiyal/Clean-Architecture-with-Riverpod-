import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rso_login/core/utils/theme/app_colors.dart';
import 'package:rso_login/features/authentication/presentation/screen/otp_screen.dart';
import '../../../../core/utils/enum/api_result.dart';
import '../../../../core/utils/enum/auth_state.dart';
import '../../domain/model/setup_request.dart';
import '../providers/auth_notifier.dart';

class DeviceRegisterScreen extends ConsumerStatefulWidget {
  final bool newDeviceRequest;

  const DeviceRegisterScreen({super.key, this.newDeviceRequest = false});

  @override
  ConsumerState<DeviceRegisterScreen> createState() =>
      _DeviceRegisterScreenState();
}

class _DeviceRegisterScreenState extends ConsumerState<DeviceRegisterScreen> {
  final _userIdController = TextEditingController();
  final deviceInfoPlugin = DeviceInfoPlugin();

  String _installationId = 'Unknown';
  String _deviceName = '';
  String _deviceModel = '';
  String _osVersion = '';

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _initDevice();
  }

  Future<void> _initDevice() async {
    await _getInstallationId();
    await _getDeviceInfo();
  }

  Future<void> _getInstallationId() async {
    try {
      _installationId = "123456";
    } catch (_) {
      _installationId = 'Unknown';
    }
  }

  Future<void> _getDeviceInfo() async {
    if (Platform.isAndroid) {
      final info = await deviceInfoPlugin.androidInfo;
      _deviceName = info.manufacturer;
      _deviceModel = info.model;
      _osVersion = info.version.release;
    } else {
      final info = await deviceInfoPlugin.iosInfo;
      _deviceName = info.systemName;
      _deviceModel = info.model;
      _osVersion = info.systemVersion;
    }
    setState(() {});
  }

  Future<void> _requestOtp() async {
    // Get notifier from Riverpod
    final authNotifier = ref.read(authProvider.notifier);

    final result = await authNotifier.requestOtp(
      request: SetupRequest(
        deviceId: _installationId,
        deviceModel: '$_deviceName $_deviceModel',
        deviceOs: _osVersion,
        userCode: _userIdController.text.trim(),
        appVersion: "10",
      ),
    );

    if (result.type == APIResultType.success) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OTPVerifyScreen(
            deviceId: _installationId,
            userCode: _userIdController.text.trim(),
          ),
        ),
      );
    } else {
      final errorMessage = result.error;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: AppColors.error),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            child: Column(
              children: [
                Expanded(child: Container(color: AppColors.primaryLight)),
                Expanded(child: Container(color: AppColors.backgroundLight)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/bl_icon.png",
                height: 80,
                width: 80,
                fit: BoxFit.cover,
              ),
              SizedBox(width: 10),
              Card(
                margin: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                color: AppColors.backgroundLight,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextFormField(
                          controller: _userIdController,
                          decoration: InputDecoration(
                            label: Text('Enter User Id'),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter user id";
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 30),
                        ElevatedButton(
                          onPressed: authState.status == AuthStatus.loading
                              ? null
                              : _requestOtp,
                          child: authState.status == AuthStatus.loading
                              ? const CircularProgressIndicator(
                                  color: AppColors.white,
                                )
                              : const Text('Register'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
