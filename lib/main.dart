// ignore_for_file: empty_catches

import 'dart:io';

import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ubl/auth/auth_service.dart';
import 'package:ubl/screens/custom_bottom_nav_Bar.dart';
import 'package:ubl/screens/onboarding/login_screen.dart';

import 'provider/provider.dart'; // your providers list file

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await SharedPreferences.getInstance();

    if (Platform.isIOS) {
      try {
        final status = await AppTrackingTransparency.trackingAuthorizationStatus;

        if (status == TrackingStatus.notDetermined) {
          await Future.delayed(const Duration(milliseconds: 500));
          await AppTrackingTransparency.requestTrackingAuthorization();
        }
      } catch (e) {}
    }

    if (Platform.isAndroid || Platform.isIOS) {
      final deviceInfo = DeviceInfoPlugin();
      try {
        if (Platform.isAndroid) {
          await deviceInfo.androidInfo;
        } else if (Platform.isIOS) {
          await deviceInfo.iosInfo;
        }
      } catch (e) {}
    }
  } catch (e) {}

  final String mode = "login";
  switch (mode) {
    case "fs_home":
      AuthService.setUserType("FS");
      break;
    case "cm_home":
      AuthService.setUserType("CM");
      break;
    case "login":
      AuthService.setUserType('');
      break;
  }

  runApp(MultiProvider(providers: providers, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Widget initialScreen;
    if (AuthService.currentUserType == "FS") {
      initialScreen = const CustomBottomNavBar();
    } else if (AuthService.currentUserType == "CM") {
      initialScreen = const CustomBottomNavBar();
    } else {
      initialScreen = const LoginScreen();
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, scaffoldBackgroundColor: const Color(0xFFF5F5F5)),
      home: initialScreen,
    );
  }
}
