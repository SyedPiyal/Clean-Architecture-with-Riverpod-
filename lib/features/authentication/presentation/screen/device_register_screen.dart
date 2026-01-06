import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rso_login/features/authentication/presentation/screen/otp_screen.dart';
import '../../../../core/utils/api_result.dart';
import '../../domain/entities/setup_request.dart';
import '../providers/auth_providers.dart';
import '../providers/auth_state.dart';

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
    final notifier = ref.read(authNotifierProvider.notifier);

    final result = await notifier.requestOtp(
      SetupRequest(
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
      final errorMessage = result.error ?? "Something went wrong";

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);

    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            child: Column(
              children: [
                Expanded(child: Container(color: Color(0xFFF49627))),
                Expanded(child: Container(color: Color(0xffF6F8FA))),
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
                color: Color(0xffF6F8FA),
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
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.grey),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.grey),
                            ),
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
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Color(0xFFFF7A00),
                            minimumSize: Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: authState.status == AuthStatus.loading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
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
