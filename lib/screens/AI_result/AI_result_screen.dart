// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/screens/AI_result/store_feedback.dart';
import 'package:ubl/theme/colors.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../models/visit_call_models/store_details_model.dart' show allStoreDetails;
import '../../../models/visit_call_models/visit_call_area_model.dart' show allVisitCallAreas;
import '../../../theme/custom_appBar.dart' show CustomAppBar;
import '../../../theme/custom_buttons.dart';
import '../../../theme/text_styles.dart' show AppTextStyles;
import '../../theme/custom_padding.dart';

class AIResultScreen extends StatefulWidget {
  const AIResultScreen({super.key});

  @override
  State<AIResultScreen> createState() => _AIResultScreenState();
}

class _AIResultScreenState extends State<AIResultScreen> with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final Map<int, AnimationController> _controllers = {};
  final Map<int, Animation<double>> _animations = {};
  final Set<int> _expandedIndexes = {};

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'success':
      case 'completed':
        return const Color(0xFFACF7B6);
      case 'failed':
      case 'rejected':
        return const Color(0xBCFF8B85);
      case 'pending':
      case 'in progress':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  Future<void> _openGoogleMap(double lat, double lng) async {
    final Uri googleMapUrl = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');

    if (await canLaunchUrl(googleMapUrl)) {
      await launchUrl(googleMapUrl, mode: LaunchMode.externalApplication);
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    _searchController.dispose();
    super.dispose();
  }

  void _toggleExpand(int index) {
    if (!_controllers.containsKey(index)) {
      _controllers[index] = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));
      _animations[index] = CurvedAnimation(parent: _controllers[index]!, curve: Curves.easeInOut);
    }

    setState(() {
      if (_expandedIndexes.contains(index)) {
        _controllers[index]?.reverse();
        _expandedIndexes.remove(index);
      } else {
        _expandedIndexes.add(index);
        _controllers[index]?.forward();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "AI Result"),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              width: 100.width,
              height: 5.height,
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  side: const BorderSide(width: 1, color: Color(0xFFBFBFBF)),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset('assets/svg_icons/search.svg', width: 20, height: 20, color: Color(0xFFC9C9C9)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search Outlet',
                        hintStyle: AppTextStyles.secondarytitleText.copyWith(color: Color(0xFFC9C9C9)),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 1.height),

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: allVisitCallAreas.length,
                  itemBuilder: (context, index) {
                    final visitCallAreas = allVisitCallAreas[index];
                    final isExpanded = _expandedIndexes.contains(index);
                    final animation = _animations[index] ?? const AlwaysStoppedAnimation(0.0);

                    return Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          padding: const EdgeInsets.all(20),
                          constraints: const BoxConstraints(minHeight: 80),
                          decoration: ShapeDecoration(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              InkWell(
                                onTap: () => _toggleExpand(index),
                                child: Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(visitCallAreas.location, style: AppTextStyles.bodyText),
                                        const SizedBox(height: 2),
                                        Text(visitCallAreas.counts, style: AppTextStyles.bodysubtitleText),
                                      ],
                                    ),
                                    const Spacer(),
                                    Icon(isExpanded ? Icons.remove : Icons.add, color: DynamicColors.primaryColor),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Stores in this area (expanded content)
                        AnimatedSize(
                          duration: const Duration(milliseconds: 350),
                          curve: Curves.easeInOut,
                          child: SizeTransition(
                            sizeFactor: animation,
                            axisAlignment: -1.0,
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: allStoreDetails.length,
                                itemBuilder: (context, subIndex) {
                                  var storeDetails = allStoreDetails[subIndex];
                                  return Container(
                                    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                                    margin: const EdgeInsets.symmetric(vertical: 5),
                                    decoration: ShapeDecoration(
                                      color: Colors.white,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                    child: Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            _openGoogleMap(storeDetails.latitude, storeDetails.longitude);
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
                                          child: InkWell(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      StoreFeedback(store: storeDetails, hasPriority: true),
                                                ),
                                              );
                                            },
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Row(
                                                  children: [
                                                    Text(
                                                      storeDetails.name,
                                                      style: AppTextStyles.bodyText,
                                                      overflow: TextOverflow.ellipsis,
                                                    ),
                                                    Text(
                                                      '(${storeDetails.storeID})',
                                                      style: AppTextStyles.bodyText.copyWith(
                                                        color: Color(0xFF1C1C1E),
                                                        fontWeight: FontWeight.w500,
                                                      ),
                                                    ),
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
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  storeDetails.task,
                                                  style: AppTextStyles.bodysubtitleText,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        // Status Badge with dynamic color
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 8),
                                          height: 3.5.height,
                                          alignment: Alignment.center,
                                          decoration: ShapeDecoration(
                                            color: _getStatusColor(storeDetails.status),
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                          ),
                                          child: Text(
                                            storeDetails.status,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: storeDetails.status.toLowerCase() == 'failed'
                                                  ? Colors.red
                                                  : storeDetails.status.toLowerCase() == 'success'
                                                  ? Colors.green
                                                  : Colors.black,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(text: 'Continue', onPressed: () {}),
      ),
    );
  }
}
