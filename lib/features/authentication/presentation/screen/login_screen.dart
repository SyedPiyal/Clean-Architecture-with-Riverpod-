import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:rso_login/features/authentication/presentation/screen/home_screen.dart';

import '../../../../core/utils/api_result.dart';
import '../../../../core/model/base_response.dart';
import '../../domain/entities/login_request.dart';
import '../providers/auth_providers.dart';
import '../providers/auth_state.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({
    super.key,
    required this.deviceId,
    required this.userCode,
    this.password = '',
  });

  final String deviceId;
  final String userCode;
  final String password;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  Future<BaseResponseR<dynamic>>? _future;
  final _userIdController = TextEditingController();
  final _userPasswordController = TextEditingController();
  String _deviceName = '';
  String _deviceModel = '';
  String _osVersion = '';
  final deviceInfoPlugin = DeviceInfoPlugin();
  String? deviceNotificationToken;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _userIdController.text = widget.userCode;
      _userPasswordController.text = widget.password;
      getDeviceInfo();
    });
    super.initState();
  }

  //Get OTP Method
  Future<void> _logIn() async {
    final notifier = ref.read(authNotifierProvider.notifier);

    final result = await notifier.loginReg(
      LoginRequest(
        deviceId: widget.deviceId,
        password: _userPasswordController.text,
        userCode: _userIdController.text.trim(),
        secondaryUserCode: '',
        deviceNotificationToken: deviceNotificationToken ?? "",
        version: "10",
      ),
    );

    if (result.type == APIResultType.success) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    } else {
      final errorMessage = result.error ?? "Something went wrong";

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
      );
    }
  }

  // get device info from here.
  void getDeviceInfo() async {
    if (Platform.isAndroid) {
      deviceInfoPlugin.androidInfo.then((value) {
        _deviceName = value.manufacturer;
        _deviceModel = value.model;
        _osVersion = value.version.release;
        setState(() {});
      });
    } else {
      deviceInfoPlugin.iosInfo.then((value) {
        _deviceName = value.systemName;
        _deviceModel = value.model;
        _osVersion = value.systemVersion;
      });
    }
  }

  // Toggles the password show status
  bool _obscureText = true;

  void _toggle() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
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
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 16,
                  ),
                  child: Column(
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 16.0,
                              bottom: 40,
                            ),
                            child: Text(
                              "Login with user id",
                              style: TextStyle(
                                color: Color(0xFFFF7A00),
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          TextFormField(
                            controller: _userIdController,
                            decoration: InputDecoration(
                              label: Text("Enter User Name"),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "empty user name";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 30),

                          TextFormField(
                            decoration: InputDecoration(
                              label: Text("Enter password"),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey),
                              ),
                              contentPadding: EdgeInsets.symmetric(vertical: 6,horizontal: 6),
                              suffix: IconButton(
                                onPressed: () {
                                  _toggle();
                                },
                                icon: Icon(
                                  _obscureText
                                      ? FontAwesomeIcons.eyeSlash
                                      : FontAwesomeIcons.eye,
                                ),
                              ),
                            ),
                            controller: _userPasswordController,
                            inputFormatters: [],
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Password Can not be empty";
                              } else if (value.length > 92) {
                                return "invalid password";
                              }
                              return null;
                            },
                            obscureText: _obscureText,
                          ),
                          SizedBox(height: 30),
                          FutureBuilder(
                            future: _future,
                            builder: (context, snapshot) {
                              return ElevatedButton(
                                onPressed:
                                    authState.status == AuthStatus.loading
                                    ? null
                                    : _logIn,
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
                              );
                            },
                          ),
                        ],
                      ),
                    ],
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
