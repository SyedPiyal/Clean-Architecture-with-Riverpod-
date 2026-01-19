import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:rso_login/core/utils/extension/context_extension.dart';
import 'package:rso_login/core/utils/theme/app_colors.dart';
import 'package:rso_login/features/authentication/presentation/providers/auth_notifier.dart';
import 'package:rso_login/features/authentication/presentation/screen/login_screen.dart';
import '../../../../core/utils/enum/api_result.dart';
import '../../../../core/model/base_response.dart';
import '../../../../core/utils/enum/auth_state.dart';
import '../../../../gen/assets.gen.dart';
import '../../data/model/setup_request.dart';

class CreatePasswordScreen extends ConsumerStatefulWidget {
  final String deviceId;
  final String userCode;

  const CreatePasswordScreen({
    super.key,
    required this.userCode,
    required this.deviceId,
  });

  @override
  ConsumerState<CreatePasswordScreen> createState() =>
      _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends ConsumerState<CreatePasswordScreen> {
  // variables
  final _userPasswordController = TextEditingController();
  final _userConfrimPasswordController = TextEditingController();
  Future<BaseResponse<dynamic>>? _future;
  final GlobalKey<FormState> _formKey = GlobalKey();
  final deviceInfoPlugin = DeviceInfoPlugin();
  String _deviceModel = '';
  String _osVersion = '';

  //Verify OTP
  Future<void> _createPassword() async {
    final notifier = ref.read(authProvider.notifier);

    final result = await notifier.changePassword(
      request: SetupRequest(
        deviceId: widget.deviceId,
        userCode: widget.userCode,
        password: _userPasswordController.text,
        appVersion: "10",
        deviceModel: _deviceModel,
        deviceOs: _osVersion,
      ),
    );

    if (result.type == APIResultType.success) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LoginScreen(
            deviceId: widget.deviceId,
            userCode: widget.userCode,
            password: _userPasswordController.text,
          ),
        ),
      );
    } else {
      final errorMessage = result.error ?? "Something went wrong";

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: AppColors.error),
      );
    }
  }

  // get device info from here.
  void getDeviceInfo() async {
    if (Platform.isAndroid) {
      deviceInfoPlugin.androidInfo.then((value) {
        _deviceModel = value.model;
        _osVersion = value.version.release;
        setState(() {});
      });
    } else {
      deviceInfoPlugin.iosInfo.then((value) {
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

  // Toggles the password show status
  bool _obscureText2 = true;

  void _toggle2() {
    setState(() {
      _obscureText2 = !_obscureText2;
    });
  }

  bool isConsecutive(String password) {
    return RegExp(
      r'([a-zA-Z0-9@!#$%^&*/<>.,;:|=_?])\1(?=[a-zA-Z0-9]){0,}',
    ).hasMatch(password);
  }

  bool isSame(String password) {
    RegExp pattern = RegExp(r'^(\d)\1+$', caseSensitive: false);
    bool matchFound = pattern.hasMatch(password);

    return matchFound;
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
                      Form(
                        key: _formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: Text(
                                "Create Password",
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ),

                            TextFormField(
                              decoration: InputDecoration(
                                label: Text("Enter Password"),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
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
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Enter Password";
                                } else if (isConsecutive(value)) {
                                  return "warning password consecutive";
                                } else if (isSame(value)) {
                                  return "warning password same";
                                } else if (value.length > 92) {
                                  return "invalid password";
                                }
                                return null;
                              },
                              obscureText: _obscureText,
                            ),
                            SizedBox(height: 20),
                            TextFormField(
                              decoration: InputDecoration(
                                label: Text("Re-Enter Password"),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 6,
                                ),
                                suffix: IconButton(
                                  onPressed: () {
                                    _toggle2();
                                  },
                                  icon: Icon(
                                    _obscureText2
                                        ? FontAwesomeIcons.eyeSlash
                                        : FontAwesomeIcons.eye,
                                  ),
                                ),
                              ),
                              controller: _userConfrimPasswordController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Enter Password";
                                } else if (isConsecutive(value)) {
                                  return "warning password consecutive";
                                } else if (isSame(value)) {
                                  return "warning password same";
                                } else if (value !=
                                    _userPasswordController.text) {
                                  return "warning password mismatch";
                                }
                                return null;
                              },
                              obscureText: _obscureText2,
                            ),
                            SizedBox(height: 50),
                            FutureBuilder(
                              future: _future,
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                }
                                return ElevatedButton(
                                  onPressed:
                                      authState.status == AuthStatus.loading
                                      ? null
                                      : _createPassword,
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
                                      : const Text('Create Password'),
                                );
                              },
                            ),
                          ],
                        ),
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
