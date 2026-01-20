// ignore_for_file: use_build_context_synchronously
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geolocator/geolocator.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/visit_call_models/store_details_model.dart';
import 'package:ubl/screens/visit_call/task_execution_screen.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_buttons.dart';
import 'package:ubl/theme/text_styles.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../theme/colors.dart';
import '../../../utils/image_picker_utils.dart' show ImagePickerUtils;
import '../../theme/custom_padding.dart';
import '../custom_bottom_nav_Bar.dart';

class OutletDetails extends StatefulWidget {
  final StoreDetailsModel store;

  const OutletDetails({super.key, required this.store});

  @override
  State<OutletDetails> createState() => _OutletDetailsState();
}

class _OutletDetailsState extends State<OutletDetails> with SingleTickerProviderStateMixin {
  bool _isYes = true;
  File? _outsideImage;
  File? _insideImage;
  bool _showStoreDetails = false;
  String? _selectedReason;

  late AnimationController _controller;
  late Animation<double> _offsetAnimation;
  bool _showError = false;

  final List<String> _reasons = ["Shop closed", "Permanently closed", "No execution needed", "Permission denied"];

  bool _isWithinRadius = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 800), vsync: this);

    _offsetAnimation = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: -10.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -10.0, end: 10.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 10.0, end: -10.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -10.0, end: 10.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 10.0, end: 0.0), weight: 1),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _checkLocationRadius();
  }

  Future<void> _checkLocationRadius() async {
    try {
      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      double distanceInMeters = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        widget.store.latitude,
        widget.store.longitude,
      );
      setState(() {
        _isWithinRadius = distanceInMeters <= 50;
      });
    } catch (e) {
      setState(() {
        _isWithinRadius = false;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _pickImage(bool isOutside) async {
    final File? image = await ImagePickerUtils.showImageSourceBottomSheet(context);
    if (image != null) {
      setState(() {
        if (isOutside) {
          _outsideImage = image;
        } else {
          _insideImage = image;
        }
        _showError = false;
      });
    }
  }

  Future<void> _showPhotoPreview(File image, bool isOutside) async {
    await showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Stack(
          children: [
            Container(
              color: Colors.black,
              width: double.infinity,
              height: double.infinity,
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(image, fit: BoxFit.contain),
                ),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: SvgPicture.asset('assets/svg_icons/cross.svg'),
              ),
            ),
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Red Retake Button
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                    child: IconButton(
                      onPressed: () async {
                        Navigator.pop(context);
                        if (isOutside) {
                          await _pickImage(true);
                        } else {
                          await _pickImage(false);
                        }
                      },
                      icon: const Icon(Icons.refresh, color: Colors.red, size: 28),
                    ),
                  ),
                  const SizedBox(width: 32),
                  // Green Tick Button
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.check, color: Colors.green, size: 28),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _validateAndContinue() {
    if (!_isYes) {
      if (_selectedReason == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please select a reason to continue."), backgroundColor: Colors.black87),
        );
        return;
      }

      Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomBottomNavBar()));
      return;
    }

    if (_outsideImage == null && _insideImage == null) {
      setState(() => _showError = true);
      _controller.forward(from: 0);
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TaskExecutionScreen(store: widget.store, appBarTitle: widget.store.name),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = widget.store;
    return Scaffold(
      appBar: const CustomAppBar(title: "Outlet Details"),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 100.width,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                decoration: ShapeDecoration(
                  color: _isWithinRadius ? const Color(0xFFC3E6CE) : const Color(0xFFFFDBD9),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Row(
                  crossAxisAlignment: _showStoreDetails ? CrossAxisAlignment.start : CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () async {
                        final lat = store.latitude;
                        final lng = store.longitude;
                        final url = Uri.parse(
                          'https://www.google.com/maps/search/?api=1&query=$lat,$lng&query_place_id=store',
                        );
                        if (await canLaunchUrl(url)) {
                          await launchUrl(url, mode: LaunchMode.externalApplication);
                        } else {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(const SnackBar(content: Text('Could not open Google Maps')));
                        }
                      },
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: const Color(0xFF1A1A1A),
                        backgroundImage: const AssetImage('assets/images/pinned_location.jpg'),
                        onBackgroundImageError: (_, __) {},
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${store.name}(${store.storeID})',
                            style: AppTextStyles.bodyText.copyWith(
                              color: DynamicColors.primaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),

                          Text('Task: ${store.task}', style: AppTextStyles.bodysubtitleText),
                          const SizedBox(height: 4),

                          AnimatedSize(
                            duration: const Duration(milliseconds: 300),
                            child: _showStoreDetails
                                ? Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text.rich(
                                        TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Channel : ',
                                              style: TextStyle(
                                                color: const Color(0xFF48484A),
                                                fontSize: 12,
                                                fontFamily: 'Fustat',
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            TextSpan(
                                              text: store.channel,
                                              style: TextStyle(
                                                color: const Color(0xFF48484A),
                                                fontSize: 12,
                                                fontFamily: 'Fustat',
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 4),

                                      Row(
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                'Phone: ',
                                                style: TextStyle(
                                                  color: const Color(0xFF48484A),
                                                  fontSize: 12,
                                                  fontFamily: 'Fustat',
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              Text(store.phone, style: AppTextStyles.bodysubtitleText),
                                            ],
                                          ),
                                          SizedBox(width: 8),

                                          InkWell(
                                            onTap: () {
                                              showModalBottomSheet(
                                                context: context,
                                                backgroundColor: Colors.transparent,
                                                isScrollControlled: true,
                                                builder: (context) {
                                                  return FractionallySizedBox(
                                                    heightFactor: 0.4,
                                                    child: Container(
                                                      padding: const EdgeInsets.only(right: 20, left: 20, top: 8),
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                                      ),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          // Top handle centered
                                                          Align(
                                                            alignment: Alignment.center,
                                                            child: Container(
                                                              width: 44,
                                                              height: 4,
                                                              decoration: ShapeDecoration(
                                                                color: const Color(0xFFDEDEDE),
                                                                shape: RoundedRectangleBorder(
                                                                  borderRadius: BorderRadius.circular(4),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding: const EdgeInsets.symmetric(horizontal: 10),
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                SizedBox(height: 16),
                                                                Text(
                                                                  'Change Phone Number',
                                                                  style: TextStyle(
                                                                    color: const Color(0xFF464892),
                                                                    fontSize: 20,
                                                                    fontFamily: 'Archivo',
                                                                    fontWeight: FontWeight.w600,
                                                                    height: 1.20,
                                                                    letterSpacing: 0.20,
                                                                  ),
                                                                ),
                                                                const SizedBox(height: 20),
                                                                Text(
                                                                  'CURRENT PHONE NUMBER',
                                                                  style: TextStyle(
                                                                    color: const Color(0xFF48484A),
                                                                    fontSize: 14,
                                                                    fontFamily: 'Fustat',
                                                                    fontWeight: FontWeight.w400,
                                                                    height: 1.43,
                                                                    letterSpacing: 0.28,
                                                                  ),
                                                                ),
                                                                const SizedBox(height: 8),
                                                                TextField(
                                                                  controller: TextEditingController(
                                                                    text: store.phone.replaceAll(
                                                                      RegExp(r'Phone:\s*'),
                                                                      '',
                                                                    ),
                                                                  ),
                                                                  decoration: InputDecoration(
                                                                    border: OutlineInputBorder(
                                                                      borderRadius: BorderRadius.circular(8),
                                                                      borderSide: BorderSide(
                                                                        color: DynamicColors.primaryColor,
                                                                        width: 2,
                                                                      ),
                                                                    ),
                                                                    focusedBorder: OutlineInputBorder(
                                                                      borderRadius: BorderRadius.circular(8),
                                                                      borderSide: BorderSide(
                                                                        color: DynamicColors.primaryColor,
                                                                        width: 2,
                                                                      ),
                                                                    ),
                                                                    contentPadding: const EdgeInsets.symmetric(
                                                                      horizontal: 12,
                                                                      vertical: 12,
                                                                    ),
                                                                  ),
                                                                  readOnly: true,
                                                                ),
                                                                const SizedBox(height: 16),
                                                                Text(
                                                                  'NEW PHONE NUMBER',
                                                                  style: TextStyle(
                                                                    color: const Color(0xFF48484A),
                                                                    fontSize: 14,
                                                                    fontFamily: 'Fustat',
                                                                    fontWeight: FontWeight.w400,
                                                                    height: 1.43,
                                                                    letterSpacing: 0.28,
                                                                  ),
                                                                ),
                                                                const SizedBox(height: 8),
                                                                TextField(
                                                                  decoration: InputDecoration(
                                                                    border: OutlineInputBorder(
                                                                      borderRadius: BorderRadius.circular(8),
                                                                      borderSide: BorderSide(
                                                                        color: DynamicColors.primaryColor,
                                                                        width: 2,
                                                                      ),
                                                                    ),
                                                                    focusedBorder: OutlineInputBorder(
                                                                      borderRadius: BorderRadius.circular(8),
                                                                      borderSide: BorderSide(
                                                                        color: DynamicColors.primaryColor,
                                                                        width: 2,
                                                                      ),
                                                                    ),
                                                                    contentPadding: const EdgeInsets.symmetric(
                                                                      horizontal: 12,
                                                                      vertical: 12,
                                                                    ),
                                                                  ),
                                                                  keyboardType: TextInputType.phone,
                                                                ),
                                                                SizedBox(height: 5.height),
                                                              ],
                                                            ),
                                                          ),
                                                          Row(
                                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment.center, // Added for consistency
                                                            children: [
                                                              Container(
                                                                decoration: ShapeDecoration(
                                                                  color: Colors.white,
                                                                  shape: RoundedRectangleBorder(
                                                                    side: BorderSide(
                                                                      width: 1,
                                                                      color: const Color(0xFFEAF2FF),
                                                                    ),
                                                                    borderRadius: BorderRadius.circular(12),
                                                                  ),
                                                                ),
                                                                child: CustomButtonStyles.whiteHalfButton(
                                                                  onPressed: () {
                                                                    Navigator.pop(context);
                                                                  },
                                                                  text: "Cancel",
                                                                ),
                                                              ),
                                                              CustomButtonStyles.blueHalfButton(
                                                                onPressed: () {
                                                                  Navigator.pop(context);
                                                                },
                                                                text: "Done",
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                            child: Text(
                                              'Change',
                                              style: TextStyle(
                                                color: const Color(0xFF464892),
                                                fontSize: 10,
                                                fontFamily: 'Fustat',
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Text(
                                            'Address: ',
                                            style: TextStyle(
                                              color: const Color(0xFF48484A),
                                              fontSize: 12,
                                              fontFamily: 'Fustat',
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Text(store.address, style: AppTextStyles.bodysubtitleText),
                                        ],
                                      ),
                                    ],
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _showStoreDetails = !_showStoreDetails;
                        });
                      },
                      child: Icon(
                        _showStoreDetails ? Icons.remove : Icons.add,
                        color: DynamicColors.primaryColor,
                        size: 28,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 2.height),
              Text("Visit Type", style: AppTextStyles.bodyTitleText),
              SizedBox(height: 1.height),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isYes = true;
                    _selectedReason = null;
                  });
                },
                child: Row(
                  children: [
                    _buildCustomRadio(selected: _isYes),
                    const SizedBox(width: 10),
                    const Text("Yes (Execute tasks)", style: AppTextStyles.secondarytitleText),
                  ],
                ),
              ),
              SizedBox(height: 1.5.height),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isYes = false;
                  });
                },
                child: Row(
                  children: [
                    _buildCustomRadio(selected: !_isYes),
                    const SizedBox(width: 10),
                    const Text("No (Skip with Reason)", style: AppTextStyles.secondarytitleText),
                  ],
                ),
              ),

              SizedBox(height: 2.height),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Outside Photo", style: AppTextStyles.bodyTitleText),
                          SizedBox(height: 1.height),
                          GestureDetector(
                            onTap: () {
                              if (_outsideImage != null) {
                                _showPhotoPreview(_outsideImage!, true);
                              } else {
                                _pickImage(true);
                              }
                            },
                            child: Container(
                              width: 20.height,
                              height: 20.height,
                              decoration: ShapeDecoration(
                                color: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              child: _outsideImage == null
                                  ? Center(child: SvgPicture.asset('assets/svg_icons/camera.svg'))
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.file(_outsideImage!, fit: BoxFit.fill),
                                    ),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Inside Photo", style: AppTextStyles.bodyTitleText),
                          SizedBox(height: 1.height),
                          GestureDetector(
                            onTap: () {
                              if (_insideImage != null) {
                                _showPhotoPreview(_insideImage!, false);
                              } else {
                                _pickImage(false);
                              }
                            },
                            child: Container(
                              width: 20.height,
                              height: 20.height,
                              decoration: ShapeDecoration(
                                color: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              ),
                              child: _insideImage == null
                                  ? Center(child: SvgPicture.asset('assets/svg_icons/camera.svg'))
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.file(_insideImage!, fit: BoxFit.fill),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Outside photo is mandatory",
                    style: AppTextStyles.secondarytitleText.copyWith(color: _showError ? Colors.red : Colors.black54),
                  ),
                ],
              ),

              if (!_isYes) ...[
                SizedBox(height: 1.height),
                Text("Reason for skip", style: AppTextStyles.bodyTitleText),
                SizedBox(height: 1.height),
                // List of reason options
                ..._reasons.map((reason) {
                  final isSelected = _selectedReason == reason;
                  return Padding(
                    padding: EdgeInsets.only(bottom: 1.2.height),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedReason = reason;
                        });
                      },
                      child: Row(
                        children: [
                          _buildCustomRadio(selected: isSelected),
                          const SizedBox(width: 10),
                          Text(reason, style: AppTextStyles.secondaryText),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).viewInsets.bottom + 30),
        child: CustomButtonStyles.fullButton(
          onPressed: _validateAndContinue,
          text: 'Continue',
          enabled: _isYes ? (_outsideImage != null || _insideImage != null) : _selectedReason != null,
        ),
      ),
    );
  }

  Widget _buildCustomRadio({required bool selected}) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: DynamicColors.primaryColor, width: selected ? 7 : 2),
      ),
      child: Center(
        child: selected
            ? Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}
