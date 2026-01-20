import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/custom_appBar.dart';

import '../../../../models/visit_call_models/store_details_model.dart' show allStoreDetails;
import '../../../../models/visit_call_models/visit_call_area_model.dart';
import '../../../../theme/colors.dart';
import '../../../../theme/text_styles.dart' show AppTextStyles;
import '../../../auth/auth_service.dart';
import '../../AI_result/store_feedback.dart';

class TodayVisitsTab extends StatefulWidget {
  const TodayVisitsTab({super.key});
  @override
  State<TodayVisitsTab> createState() => _TodayVisitsTabState();
}

class _TodayVisitsTabState extends State<TodayVisitsTab> with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final Map<int, AnimationController> _controllers = {};
  final Map<int, Animation<double>> _animations = {};
  final Set<int> _expandedIndexes = {};
  final Set<int> _expandedStoreIndexes = {};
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

  final isFS = AuthService.isFS;
  int _selectedIndex = 0;
  Widget _buildToggle(int index, String label) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        width: 28.85.width,
        height: 3.5.height,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: ShapeDecoration(
          color: (isSelected ? DynamicColors.primaryColor : Colors.white),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: Text(label, style: TextStyle(color: (isSelected ? Colors.white : DynamicColors.primaryColor))),
      ),
    );
  }

  void _toggleExpand(int index) {
    if (!_controllers.containsKey(index)) {
      _controllers[index] = AnimationController(vsync: this, duration: const Duration(milliseconds: 350));
      _animations[index] = CurvedAnimation(parent: _controllers[index]!, curve: Curves.easeInOut);
    }

    setState(() {
      if (_expandedIndexes.contains(index)) {
        _expandedIndexes.remove(index);
        _controllers[index]?.reverse();
      } else {
        _expandedIndexes.add(index);
        _controllers[index]?.forward();
      }
    });
  }

  void _toggleStoreExpand(int index) {
    setState(() {
      if (_expandedStoreIndexes.contains(index)) {
        _expandedStoreIndexes.remove(index);
      } else {
        _expandedStoreIndexes.add(index);
      }
    });
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isFS) {
      return Scaffold(
        appBar: CustomAppBar(title: '', showBackButton: false),
        backgroundColor: DynamicColors.backgroundColor,
        body: Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: _buildTodayVisitsContent()),
      );
    } else {
      return Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: _buildTodayVisitsContent());
    }
  }

  Widget _buildTodayVisitsContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /* isFS
            ? Container(
                width: 95.width,
                height: 5.height,
                clipBehavior: Clip.antiAlias,
                padding: EdgeInsetsGeometry.all(7),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                ),
                child: Row(
                  children: [_buildToggle(0, 'all'), _buildToggle(1, 'Pending'), _buildToggle(2, 'Completed')],
                ),
              )
            : */
        Column(
          children: [
            Container(
              alignment: Alignment.center,
              width: 100.width,
              height: 6.height,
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
                  SvgPicture.asset('assets/svg_icons/search.svg', width: 20, height: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: AppTextStyles.secondarytitleText.copyWith(color: const Color(0xFFC9C9C9)),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 2.height),
            Container(
              width: 95.width,
              height: 5.height,
              clipBehavior: Clip.antiAlias,
              padding: EdgeInsetsGeometry.all(7),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
              ),
              child: Row(children: [_buildToggle(0, 'all'), _buildToggle(1, 'Completed'), _buildToggle(2, 'Skipped')]),
            ),
          ],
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
                    // Area Header
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      padding: const EdgeInsets.all(10),
                      constraints: const BoxConstraints(minHeight: 90),
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
                                padding: const EdgeInsets.all(10),
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                constraints: const BoxConstraints(minHeight: 70),
                                decoration: ShapeDecoration(
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                ),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 25,
                                      backgroundColor: const Color(0xFF1A1A1A),
                                      backgroundImage: const AssetImage('assets/images/pinned_location.jpg'),
                                      onBackgroundImageError: (_, __) {},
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
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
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
    );
  }

  /* Widget _buildStoreItem(StoreDetailsModel storeDetails, int subIndex) {
    final isStoreExpanded = _expandedStoreIndexes.contains(subIndex);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(10),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: const Color(0xFF1A1A1A),
            backgroundImage: const AssetImage('assets/images/pinned_location.jpg'),
            onBackgroundImageError: (_, _) {},
          ),
          const SizedBox(width: 16),
          Expanded(
            child: InkWell(
              onTap: () {},
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        storeDetails.name,
                        style: AppTextStyles.bodyText.copyWith(
                          color: DynamicColors.primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Container(
                        width: 13,
                        height: 13,
                        alignment: Alignment.center,
                        decoration: const ShapeDecoration(color: DynamicColors.primaryColor, shape: OvalBorder()),
                        child: Text(
                          'P',
                          style: TextStyle(color: Colors.white, fontSize: 11, fontFamily: 'Patrick Hand'),
                        ),
                      ),
                    ],
                  ),
                  Text(storeDetails.task, style: AppTextStyles.bodysubtitleText),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    child: isStoreExpanded
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 8),
                              Text(storeDetails.phone, style: AppTextStyles.bodysubtitleText),
                              const SizedBox(height: 4),
                              Text(storeDetails.address, style: AppTextStyles.bodysubtitleText),
                            ],
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () => _toggleStoreExpand(subIndex),
            child: Icon(isStoreExpanded ? Icons.remove : Icons.add, color: DynamicColors.primaryColor, size: 28),
          ),
        ],
      ),
    );
  }*/
}
