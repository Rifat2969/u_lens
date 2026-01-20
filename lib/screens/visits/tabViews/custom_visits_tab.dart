import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';

import '../../../../models/visit_call_models/store_details_model.dart' show allStoreDetails;
import '../../../../models/visit_call_models/visit_call_area_model.dart' show allVisitCallAreas;
import '../../../../theme/colors.dart';
import '../../../../theme/custom_calender.dart';
import '../../../../theme/text_styles.dart';
import '../../AI_result/store_feedback.dart';

class CustomVisitsTab extends StatefulWidget {
  const CustomVisitsTab({super.key});

  @override
  State<CustomVisitsTab> createState() => _CustomVisitsTabState();
}

class _CustomVisitsTabState extends State<CustomVisitsTab> with SingleTickerProviderStateMixin {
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

  DateTime? _selectedDate;
  final Set<int> _expandedIndexes = {};
  final Set<int> _expandedStoreIndexes = {};
  final Map<int, AnimationController> _controllers = {};
  final Map<int, Animation<double>> _animations = {};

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
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _selectedDate == null ? '' : _formatDate(_selectedDate!),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500, fontFamily: 'Patrick Hand'),
              ),
              TextButton(
                onPressed: _showCalendarBottomSheet,
                child: Text(
                  _selectedDate == null ? "Select Date" : "Re-Select Date",
                  style: TextStyle(color: Colors.blueAccent, fontSize: 16, fontFamily: 'Patrick Hand'),
                ),
              ),
            ],
          ),
          SizedBox(height: 1.5.height),
          Expanded(child: _buildStoreList()),
        ],
      ),
    );
  }

  void _showCalendarBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return FractionallySizedBox(
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 15),

            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
            ),
            child: SafeArea(
              child: CustomCalendar(
                title: 'SELECT DATE',
                selectedDate: _selectedDate,
                onDateSelected: (selectedDate) {
                  setState(() {
                    _selectedDate = selectedDate;
                  });
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')} "
        "${_monthName(date.month)} ${date.year}";
  }

  String _monthName(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Widget _buildStoreList() {
    return SingleChildScrollView(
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
                                        builder: (context) => StoreFeedback(store: storeDetails, hasPriority: true),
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
    );
  }
}
