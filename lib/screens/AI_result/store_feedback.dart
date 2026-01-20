// ignore_for_file: deprecated_member_use

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../models/ai_result_model/ai_result_photos.dart';
import '../../../models/visit_call_models/store_details_model.dart' show StoreDetailsModel;
import '../../../models/visit_call_models/visit_call_area_model.dart' show allTasks;
import 'csd_ai_result.dart';
import 'sop_ai_result.dart';
import 'sos_ai_result.dart';
import 'sost_ai_result.dart';

class StoreFeedback extends StatefulWidget {
  final StoreDetailsModel store;
  final bool hasPriority;
  const StoreFeedback({super.key, required this.store, required this.hasPriority});
  @override
  State<StoreFeedback> createState() => _StoreFeedbackState();
}

class _StoreFeedbackState extends State<StoreFeedback> with TickerProviderStateMixin {
  // Track retake count and button text separately for each index
  final Map<int, int> _retakeCounts = {0: 0, 1: 0, 2: 0};
  final Map<int, String> _retakeButtonTexts = {0: 'Retake', 1: 'Retake', 2: 'Retake'};
  final List<File?> _galleryPhotos = List<File?>.filled(5, null);
  final Map<int, bool> _expandedStates = {};
  final Map<int, AnimationController> _animationControllers = {};
  final Map<int, Animation<double>> _animations = {};
  final Map<int, bool> _expandedChallengeRemarks = {};
  final Map<int, GlobalKey> _challengeRemarksKeys = {};

  // Helper method to get status color
  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'success':
      case 'completed':
        return const Color(0xFFACF7B6); // Green
      case 'failed':
      case 'rejected':
        return const Color(0xBCFF8B85); // Red
      case 'pending':
      case 'in progress':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  void _toggleExpand(int index) {
    if (index != 0 && index != 1 && index != 2 && index != 3) return;

    // Ensure all containers use the same transition duration of 500 milliseconds
    if (!_animationControllers.containsKey(index)) {
      _animationControllers[index] = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 500),
        reverseDuration: const Duration(milliseconds: 500),
      );
      _animations[index] = CurvedAnimation(
        parent: _animationControllers[index]!,
        curve: Curves.easeInOut,
        reverseCurve: Curves.easeInOut,
      );
    }

    setState(() {
      if (_expandedStates[index] == true) {
        _expandedStates[index] = false;
        _animationControllers[index]?.reverse();
        _expandedChallengeRemarks[index] = false;
      } else {
        _expandedStates[index] = true;
        _animationControllers[index]?.forward();
      }
    });
  }

  void _toggleChallengeRemarks(int index) {
    setState(() {
      _expandedChallengeRemarks[index] = !(_expandedChallengeRemarks[index] ?? false);
    });
  }

  Widget _buildChallengeRemarksItem(String title) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(4), color: Colors.transparent),
        child: Text(title, style: AppTextStyles.bodysubtitleText.copyWith(fontSize: 11, fontWeight: FontWeight.w500)),
      ),
    );
  }

  // Update methods for child widgets
  void _updateRetakeCount(int index, int newCount) {
    setState(() {
      _retakeCounts[index] = newCount;
    });
  }

  void _updateRetakeButtonText(int index, String newText) {
    setState(() {
      _retakeButtonTexts[index] = newText;
    });
  }

  void _updateGalleryPhoto(int index, File image) {
    setState(() {
      _galleryPhotos[index] = image;
    });
  }

  @override
  void initState() {
    super.initState();

    for (int i = 0; i < allTasks.length; i++) {
      _expandedStates[i] = false;
      _expandedChallengeRemarks[i] = false;
      _challengeRemarksKeys[i] = GlobalKey();
    }
  }

  @override
  void dispose() {
    for (var controller in _animationControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = widget.store;
    return Scaffold(
      appBar: CustomAppBar(title: store.name),
      backgroundColor: DynamicColors.backgroundColor,
      body: SingleChildScrollView(
        padding: DynamicPadding.bodyPadding,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      constraints: const BoxConstraints(minHeight: 70),
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              InkWell(
                                onTap: () async {
                                  final lat = widget.store.latitude;
                                  final lng = widget.store.longitude;
                                  final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
                                  // Store context before async operation
                                  final currentContext = context;
                                  if (await canLaunchUrl(url)) {
                                    await launchUrl(url, mode: LaunchMode.externalApplication);
                                  } else {
                                    if (currentContext.mounted) {
                                      ScaffoldMessenger.of(
                                        currentContext,
                                      ).showSnackBar(const SnackBar(content: Text('Could not open Google Maps')));
                                    }
                                  }
                                },
                                child: CircleAvatar(
                                  radius: 25,
                                  backgroundColor: const Color(0xFF1A1A1A),
                                  backgroundImage: const AssetImage('assets/images/pinned_location.jpg'),
                                  onBackgroundImageError: (_, __) {},
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          store.name,
                                          style: AppTextStyles.bodyText,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          '(${store.storeID})',
                                          style: AppTextStyles.bodyText.copyWith(
                                            color: Color(0xFF1C1C1E),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),

                                        if (widget.hasPriority) ...[
                                          const SizedBox(width: 3),
                                          Container(
                                            width: 18,
                                            height: 18,
                                            alignment: Alignment.center,
                                            decoration: const ShapeDecoration(
                                              color: DynamicColors.primaryColor,
                                              shape: OvalBorder(),
                                            ),
                                            child: const Text(
                                              'P',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 13,
                                                fontFamily: 'Patrick Hand',
                                              ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Task: ${store.task}',
                                      style: AppTextStyles.bodysubtitleText,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              // Store Status Badge
                              InkWell(
                                onTap: () => _toggleExpand(0),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  height: 3.5.height,
                                  alignment: Alignment.center,
                                  decoration: ShapeDecoration(
                                    color: _getStatusColor(store.status),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  ),
                                  child: Text(
                                    store.status,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: store.status.toLowerCase() == 'failed'
                                          ? Colors.red
                                          : store.status.toLowerCase() == 'success'
                                          ? Colors.green
                                          : Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text('Outlet code: ${store.outletCode}', style: AppTextStyles.bodysubtitleText),
                    ),
                    // Gallery Photos
                    SizedBox(height: 2.height),
                    SizedBox(
                      height: 100,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemCount: aiResultPhotos.length,
                        itemBuilder: (context, index) {
                          final photo = aiResultPhotos[index];
                          return Container(
                            width: 100,
                            margin: EdgeInsets.only(
                              left: index == 0 ? 20 : 10,
                              right: index == aiResultPhotos.length - 1 ? 20 : 10,
                            ),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Builder(
                                builder: (context) {
                                  try {
                                    return Image.asset(
                                      photo.path,
                                      width: double.infinity,
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                    );
                                  } catch (e) {
                                    return Center(
                                      child: Text(
                                        'No picture found',
                                        style: TextStyle(fontSize: 12, color: Colors.grey),
                                        textAlign: TextAlign.center,
                                      ),
                                    );
                                  }
                                },
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 2.height),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: allTasks.length,
                      itemBuilder: (context, index) {
                        var taskDetails = allTasks[index];
                        final isExpanded =
                            (index == 0 || index == 1 || index == 2 || index == 3) && (_expandedStates[index] ?? false);
                        final isChallengeRemarksExpanded = _expandedChallengeRemarks[index] ?? false;
                        final animation = _animations[index] ?? const AlwaysStoppedAnimation(0.0);

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            InkWell(
                              onTap: (index == 0 || index == 1 || index == 2 || index == 3)
                                  ? () => _toggleExpand(index)
                                  : null,
                              borderRadius: BorderRadius.circular(16),
                              child: Container(
                                height: 5.height,
                                margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                                decoration: ShapeDecoration(
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    side: const BorderSide(width: 1, color: Color(0xFFBFBFBF)),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                child: Row(
                                  children: [
                                    Text(taskDetails.task, style: AppTextStyles.secondaryText),
                                    const Spacer(),
                                    if (index == 0 || index == 1 || index == 2 || index == 3)
                                      SvgPicture.asset(
                                        'assets/svg_icons/down_arrow.svg',
                                        color: DynamicColors.primaryColor,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                            SizeTransition(
                              sizeFactor: animation,
                              child: Container(
                                margin: const EdgeInsets.only(left: 10, right: 10),
                                child: Container(
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(16),
                                      bottomRight: Radius.circular(16),
                                    ),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  child: Column(
                                    children: [
                                      if (index == 0)
                                        CsdAiResult(
                                          retakeCounts: _retakeCounts,
                                          retakeButtonTexts: _retakeButtonTexts,
                                          galleryPhotos: _galleryPhotos,
                                          updateRetakeCount: (i, count, _) => _updateRetakeCount(i, count),
                                          updateRetakeButtonText: (i, text, _) => _updateRetakeButtonText(i, text),
                                          onGalleryPhotoSelected: _updateGalleryPhoto,
                                        ),

                                      if (index == 1)
                                        SopAiResult(
                                          retakeCounts: _retakeCounts,
                                          retakeButtonTexts: _retakeButtonTexts,
                                          galleryPhotos: _galleryPhotos,
                                          updateRetakeCount: (i, count, _) => _updateRetakeCount(i, count),
                                          updateRetakeButtonText: (i, text, _) => _updateRetakeButtonText(i, text),
                                          onGalleryPhotoSelected: _updateGalleryPhoto,
                                        ),

                                      if (index == 2)
                                        SosAiResult(
                                          retakeCounts: _retakeCounts,
                                          retakeButtonTexts: _retakeButtonTexts,
                                          galleryPhotos: _galleryPhotos,
                                          updateRetakeCount: (i, count, _) => _updateRetakeCount(i, count),
                                          updateRetakeButtonText: (i, text, _) => _updateRetakeButtonText(i, text),
                                          onGalleryPhotoSelected: _updateGalleryPhoto,
                                        ),
                                      if (index == 3) const SostAiResult(),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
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
    );
  }
}
