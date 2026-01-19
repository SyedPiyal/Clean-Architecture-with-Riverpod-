import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:rso_login/core/utils/extension/context_extension.dart';
import 'package:rso_login/core/utils/theme/app_colors.dart';
import 'package:rso_login/features/authentication/presentation/providers/auth_notifier.dart';
import 'package:rso_login/features/authentication/presentation/screen/home_screen.dart';

import '../../../../core/utils/enum/api_result.dart';
import '../../../../core/model/base_response.dart';
import '../../../../core/utils/enum/auth_state.dart';
import '../../../../gen/assets.gen.dart';
import '../../data/model/login_request.dart';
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
  Future<BaseResponse<dynamic>>? _future;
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
    final notifier = ref.read(authProvider.notifier);

    final result = await notifier.login(
      request: LoginRequest(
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
      final errorMessage = result.error;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: AppColors.error),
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
    final authState = ref.watch(authProvider);
    final theme = context.theme;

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
              Assets.images.blIcon.image(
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
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          TextFormField(
                            controller: _userIdController,
                            decoration: InputDecoration(
                              label: Text("Enter User Name"),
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
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 6,
                                horizontal: 6,
                              ),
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
                                  foregroundColor: AppColors.white,
                                  backgroundColor: AppColors.primary,
                                  minimumSize: Size(double.infinity, 50),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: authState.status == AuthStatus.loading
                                    ? CircularProgressIndicator(
                                        color: AppColors.white,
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
