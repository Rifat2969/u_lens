import 'package:flutter/material.dart';

import '../auth/auth_service.dart';

class LoginProvider extends ChangeNotifier {
  // Form
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController();

  // State
  bool isLoading = false;
  String? errorMessage;

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  // ---------- Formatting ----------
  void formatPhoneNumber() {
    final digits = phoneController.text.replaceAll(RegExp(r'\D'), '');

    if (digits.length <= 3) return;

    final formatted = '${digits.substring(0, 3)}-${digits.substring(3)}';

    if (formatted != phoneController.text) {
      phoneController.value = phoneController.value.copyWith(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  // ---------- Validation ----------
  String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }

    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10) return 'Phone number must be at least 10 digits';

    return null;
  }

  bool _validateForm() {
    errorMessage = null;
    return formKey.currentState?.validate() ?? false;
  }

  String _getPhoneDigits() {
    return phoneController.text.replaceAll(RegExp(r'\D'), '');
  }

  Future<bool> login() async {
    if (!_validateForm()) return false;

    isLoading = true;
    notifyListeners();

    try {
      final phone = _getPhoneDigits();
      final success = await AuthService.authenticateUser(phone);

      if (!success) {
        errorMessage = 'Phone number not registered';
      }

      return success;
    } catch (_) {
      errorMessage = 'Login failed. Please try again.';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
