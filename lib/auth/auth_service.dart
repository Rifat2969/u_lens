// lib/auth/auth_service.dart
import 'package:flutter/foundation.dart';
import 'package:ubl/models/user/user_model.dart';

import '../utils/device_id_service.dart';

class AuthService {
  static String? _currentUserType;
  static UserModel? _currentUser;
  static String? _deviceId;

  static Future<bool> authenticateUser(String phoneNumber) async {
    try {
      final deviceId = await DeviceIdService().getDeviceId();
      _deviceId = deviceId;

      // Clean phone number (remove spaces, dashes, etc.)
      final cleanedPhone = phoneNumber.replaceAll(RegExp(r'[\s\-()+]+'), '');

      final user = allEmployees.firstWhere(
        (user) {
          // Clean stored phone numbers too
          final storedPhone = user.phoneNumber.replaceAll(RegExp(r'[\s\-()+]+'), '');
          return storedPhone == cleanedPhone;
        },
        orElse: () => UserModel(
          phoneNumber: '',
          userType: '',
          name: '',
          employeeId: '',
          territory: '',
          joinDate: '',
          region: '',
          email: '',
          photo: '',
        ),
      );

      if (user.phoneNumber.isNotEmpty) {
        _currentUser = user;
        _currentUserType = user.userType;

        if (kDebugMode) {
          print('✅ LOGIN SUCCESS');
          print('Employee ID: ${user.employeeId}');
          print('Phone Number: ${user.phoneNumber}');
          print('Device ID: $deviceId');
        }

        return true;
      }

      return false;
    } catch (e) {
      if (kDebugMode) {
        print('Authentication error: $e');
      }
      return false;
    }
  }

  // Getters
  static String? get currentDeviceId => _deviceId;
  static bool get isCM => _currentUserType == "CM";
  static bool get isFS => _currentUserType == "FS";
  static String? get currentUserType => _currentUserType; // Add this getter
  static UserModel? get currentUser => _currentUser;

  // Setter for user type
  static void setUserType(String type) {
    // Add this setter
    _currentUserType = type;
  }

  static void logout() {
    _currentUserType = null;
    _currentUser = null;
    _deviceId = null;
  }
}
