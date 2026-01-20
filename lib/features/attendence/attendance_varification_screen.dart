import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:ntp/ntp.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/custom_buttons.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../../theme/custom_appBar.dart';
import '../../models/office_details.dart';
import '../../theme/colors.dart';
import '../../theme/custom_padding.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  late final double _refLat;
  late final double _refLng;
  static const double _allowedRadius = 50;

  // UTC-6 timezone offset
  static const Duration _utcOffset = Duration(hours: -6);

  Position? _currentPosition;
  String _currentArea = 'Detecting location...';
  bool _isOutsideRadius = false;
  bool _isDropdownOpen = false;
  String _formattedDate = 'Loading...';

  File? _selfieImage;

  Future<void> _fetchNetworkTime() async {
    try {
      // Fetch time from NTP server
      final DateTime ntpTime = await NTP.now();
      // Convert to UTC-6
      final DateTime utc6Time = ntpTime.toUtc().add(_utcOffset);

      setState(() {
        _formattedDate = _formatDate(utc6Time);
      });
    } catch (e) {
      // Fallback to device time if NTP fails
      final DateTime localTime = DateTime.now().toUtc().add(_utcOffset);
      setState(() {
        _formattedDate = _formatDate(localTime);
      });
      debugPrint('NTP fetch failed, using device time: $e');
    }
  }

  String _formatDate(DateTime date) {
    final day = date.day;
    final suffix = _getDaySuffix(day);
    return "${_getWeekday(date.weekday)}, $day$suffix ${_getMonth(date.month)} ${date.year}";
  }

  String _getDaySuffix(int day) {
    if (day >= 11 && day <= 13) return 'th';
    switch (day % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }

  String _getWeekday(int weekday) {
    const names = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return names[weekday - 1];
  }

  String _getMonth(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }

  @override
  void initState() {
    super.initState();
    _refLat = officeLocations.first.latitude;
    _refLng = officeLocations.first.longitude;
    _fetchNetworkTime();
    _initLocation();
  }

  Future<void> _initLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _currentArea = 'Location service disabled');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() => _currentArea = 'Permission denied');
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );
      debugPrint('Current Latitude: ${position.latitude}');
      debugPrint('Current Longitude: ${position.longitude}');
      await setLocaleIdentifier('en');
      final placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);

      final place = placemarks.first;

      setState(() {
        _currentPosition = position;
        _currentArea = place.subLocality ?? place.locality ?? place.administrativeArea ?? 'Unknown location';
      });
    } catch (_) {
      setState(() => _currentArea = 'Location unavailable');
    }
  }

  void _validateLocation() {
    if (_currentPosition == null) return;

    final distance = Geolocator.distanceBetween(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      _refLat,
      _refLng,
    );

    if (distance <= _allowedRadius) {
      Navigator.pop(context, true);
    } else {
      setState(() {
        _isOutsideRadius = true;
      });
    }
  }

  void _toggleDropdown() {
    setState(() {
      _isDropdownOpen = !_isDropdownOpen;
    });
  }

  Future<void> _captureSelfie() async {
    try {
      // Get available cameras
      final cameras = await availableCameras();

      // Find front camera
      final frontCamera = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );

      // Initialize camera controller with front camera
      final controller = CameraController(frontCamera, ResolutionPreset.high, enableAudio: false);

      await controller.initialize();

      // Navigate to camera preview screen
      if (!mounted) return;

      final imagePath = await Navigator.push<String>(
        context,
        MaterialPageRoute(builder: (context) => _CameraPreviewScreen(controller: controller)),
      );

      if (imagePath != null) {
        setState(() {
          _selfieImage = File(imagePath);
        });
      }
    } catch (e) {
      debugPrint('Camera error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to open camera')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWithDate(title: "Attendance Verification", date: _formattedDate, showBackButton: true),
      backgroundColor: DynamicColors.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: (DynamicPadding.bodyPadding as EdgeInsets).copyWith(bottom: MediaQuery.of(context).padding.bottom),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("SELECT TOWN", style: AppTextStyles.title),
                      SizedBox(height: 0.6.height),

                      GestureDetector(
                        onTap: _toggleDropdown,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(width: 1, color: DynamicColors.linkColor),
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [Text(_currentArea, style: AppTextStyles.secondarytitleText)],
                          ),
                        ),
                      ),

                      SizedBox(height: 20),
                      _buildCameraCaptureContainer(),
                      SizedBox(height: 2.height),

                      if (_isOutsideRadius)
                        Container(
                          height: 6.height,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: ShapeDecoration(
                            color: DynamicColors.LocationBarBg,
                            shape: RoundedRectangleBorder(
                              side: BorderSide(width: 2, color: DynamicColors.LocationBarBg),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset("assets/svg_icons/warning.svg"),
                              const SizedBox(width: 10),
                              Text('Location outside allowed area', style: AppTextStyles.secondaryText),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).viewInsets.bottom + 30),
        child: _isOutsideRadius
            ? Row(
                children: [
                  Expanded(
                    child: CustomButtonStyles.whiteHalfButton(
                      onPressed: () async {
                        await _captureSelfie();
                        _initLocation();
                        setState(() {
                          _isOutsideRadius = false;
                        });
                      },
                      text: 'Retry',
                    ),
                  ),
                  SizedBox(width: 2.width),
                  Expanded(
                    child: CustomButtonStyles.blueHalfButton(
                      onPressed: () {
                        Navigator.pop(context, true);
                      },
                      text: 'Confirm Attendance',
                    ),
                  ),
                ],
              )
            : CustomButtonStyles.fullButton(
                onPressed: () {
                  _validateLocation();
                },
                text: "Send my attendance",
              ),
      ),
    );
  }

  Widget _buildCameraCaptureContainer() {
    // Width = screen width - 16px left - 16px right
    final containerWidth = MediaQuery.of(context).size.width - 32;

    return GestureDetector(
      onTap: _captureSelfie,
      child: Container(
        width: containerWidth,
        height: containerWidth, // Square container
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: DynamicColors.cardBackground),
        child: _selfieImage != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.file(_selfieImage!, fit: BoxFit.cover, width: containerWidth, height: containerWidth),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset('assets/svg_icons/camera.svg'),
                  const SizedBox(height: 16),
                  Text(
                    "Tap to capture selfie",
                    style: AppTextStyles.secondarytitleText.copyWith(color: DynamicColors.primaryColor),
                  ),
                ],
              ),
      ),
    );
  }
}

// Camera preview screen for capturing selfie with front camera only
class _CameraPreviewScreen extends StatefulWidget {
  final CameraController controller;

  const _CameraPreviewScreen({required this.controller});

  @override
  State<_CameraPreviewScreen> createState() => _CameraPreviewScreenState();
}

class _CameraPreviewScreenState extends State<_CameraPreviewScreen> {
  bool _isCapturing = false;

  @override
  void dispose() {
    widget.controller.dispose();
    super.dispose();
  }

  Future<void> _takePicture() async {
    if (_isCapturing) return;

    setState(() => _isCapturing = true);

    try {
      final image = await widget.controller.takePicture();
      if (mounted) {
        Navigator.pop(context, image.path);
      }
    } catch (e) {
      debugPrint('Error taking picture: $e');
      setState(() => _isCapturing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            // Camera preview - mirrored for front camera
            Center(child: Transform.flip(flipX: true, child: CameraPreview(widget.controller))),

            // Close button
            Positioned(
              top: 16,
              left: 16,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, color: Colors.white, size: 28),
              ),
            ),

            // Capture button
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: _takePicture,
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                    ),
                    child: Center(
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _isCapturing ? Colors.grey : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
