// lib/services/device_id_service.dart
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class DeviceIdService {
  static final DeviceIdService _instance = DeviceIdService._internal();
  factory DeviceIdService() => _instance;
  DeviceIdService._internal();

  static const String _deviceIdKey = 'device_id';

  Future<String> getDeviceId() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? storedId = prefs.getString(_deviceIdKey);

      if (storedId != null && storedId.isNotEmpty) {
        return storedId;
      }

      // Generate new device ID
      String newDeviceId = await _generateDeviceId();
      await prefs.setString(_deviceIdKey, newDeviceId);

      return newDeviceId;
    } catch (e) {
      return "error_${const Uuid().v4()}";
    }
  }

  Future<String> _generateDeviceId() async {
    try {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        // Use device ID or generate UUID
        String deviceId = androidInfo.id;
        if (deviceId.isNotEmpty && deviceId != "unknown") {
          return "android_$deviceId";
        }
        return "android_${const Uuid().v4()}";
      } else if (Platform.isIOS) {
        IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        // Use identifierForVendor or generate UUID
        String? vendorId = iosInfo.identifierForVendor;
        if (vendorId != null && vendorId.isNotEmpty) {
          return "ios_$vendorId";
        }
        return "ios_${const Uuid().v4()}";
      } else {
        return "other_${const Uuid().v4()}";
      }
    } catch (e) {
      return "fallback_${const Uuid().v4()}";
    }
  }
}
