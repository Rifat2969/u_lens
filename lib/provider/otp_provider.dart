import 'package:flutter/material.dart';

class OtpProvider extends ChangeNotifier {
  static const int otpLength = 5;

  final List<TextEditingController> controllers = List.generate(otpLength, (_) => TextEditingController());

  final List<FocusNode> focusNodes = List.generate(otpLength, (_) => FocusNode());

  String otpCode = '';

  @override
  void dispose() {
    for (final c in controllers) {
      c.dispose();
    }
    for (final f in focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void initFocus() {
    focusNodes.first.requestFocus();
  }

  void onTextChanged(int index, String value) {
    if (value.isNotEmpty && index < otpLength - 1) {
      focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }

    otpCode = controllers.map((c) => c.text).join();
    notifyListeners();
  }

  bool get isOtpComplete => otpCode.length == otpLength;

  void clearOtp() {
    for (final c in controllers) {
      c.clear();
    }
    otpCode = '';
    focusNodes.first.requestFocus();
    notifyListeners();
  }
}
