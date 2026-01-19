import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../utils/theme/app_colors.dart';

class CustomPinCodeField extends StatefulWidget {
  final TextEditingController controller;
  final int length;
  final ValueChanged<String> onChanged;

  const CustomPinCodeField({
    super.key,
    required this.controller,
    required this.length,
    required this.onChanged,
  });

  @override
  State<CustomPinCodeField> createState() => _CustomPinCodeFieldState();
}

class _CustomPinCodeFieldState extends State<CustomPinCodeField> {
  StreamController<ErrorAnimationType>? errorController;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    errorController = StreamController<ErrorAnimationType>();
  }

  @override
  void dispose() {
    errorController?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      controller: widget.controller,
      length: widget.length,
      onChanged: widget.onChanged,
      appContext: context,
      keyboardType: TextInputType.number,
      pinTheme: PinTheme(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        shape: PinCodeFieldShape.circle,
        fieldHeight: 50,
        fieldWidth: 50,
        errorBorderColor: AppColors.error,
        activeColor: Color(0xffDEDEDE),
        selectedColor: Colors.blueGrey,
        disabledColor: AppColors.error,
        inactiveColor: Color(0xffDEDEDE),
        selectedFillColor: Colors.white,
        inactiveFillColor: Colors.white,
        activeFillColor: Colors.white,
      ),
      errorAnimationController: errorController,
      autoFocus: true,
      cursorColor: AppColors.primary,
    );
  }
}
