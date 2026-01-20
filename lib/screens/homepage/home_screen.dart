import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/screens/homepage/quarry_components.dart';
import 'package:ubl/screens/homepage/quick_action_list.dart';
import 'package:ubl/screens/homepage/summary_container.dart';
import 'package:ubl/screens/homepage/tasks_list.dart';
import 'package:ubl/screens/homepage/team_presence_list.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_buttons.dart';

import '../../../auth/auth_service.dart';
import '../../../theme/text_styles.dart';
import '../../../utils/size_config.dart';
import '../../features/attendence/attendance_varification_screen.dart';
import '../EndDay/end_day_screen.dart';
import 'home_appBar.dart';

bool _globalAttendanceMarked = false;
bool _globalEndMyDayDismissed = false;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with AutomaticKeepAliveClientMixin {
  bool showAllTasks = false;
  final GlobalKey _tasksKey = GlobalKey();

  @override
  bool get wantKeepAlive => true;

  void _toggleTasks() {
    setState(() {
      showAllTasks = !showAllTasks;
    });

    if (showAllTasks) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final context = _tasksKey.currentContext;
        if (context != null) {
          Scrollable.ensureVisible(context, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
        }
      });
    }
  }

  void _markAttendance() async {
    final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => const AttendanceScreen()));
    if (result == true) {
      setState(() {
        _globalAttendanceMarked = true;
        _globalEndMyDayDismissed = false;
      });
    }
  }

  void _endMyDay() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => EndDayScreen()));
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    SizeConfig.initMediaQuery(context);

    final isFS = AuthService.isFS;
    final horizontalPadding = SizeConfig.horizontalPadding;
    final sectionSpacing = SizeConfig.getSpacing(20);
    final smallSpacing = SizeConfig.getSpacing(12);
    final buttonPadding = SizeConfig.getSpacing(16);

    // Clear state flags
    final showMarkAttendance = !_globalAttendanceMarked;
    final showEndMyDay = _globalAttendanceMarked && !_globalEndMyDayDismissed;

    return Scaffold(
      appBar: const HomeAppBar(),
      backgroundColor: DynamicColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: CustomScrollView(
                  slivers: [
                    if (isFS) ...[
                      // FS: current arrangement
                      const SliverToBoxAdapter(child: RepaintBoundary(child: SummaryContainer())),
                      SliverToBoxAdapter(child: SizedBox(height: sectionSpacing)),
                      const SliverToBoxAdapter(child: RepaintBoundary(child: TeamPresenceList())),
                      SliverToBoxAdapter(child: SizedBox(height: sectionSpacing)),
                      SliverToBoxAdapter(child: SizedBox(height: sectionSpacing)),
                      const SliverToBoxAdapter(child: RepaintBoundary(child: QuarryComponents())),
                      SliverToBoxAdapter(child: SizedBox(height: sectionSpacing)),
                      SliverToBoxAdapter(child: Text("Quick Actions", style: AppTextStyles.bodyTitleText)),
                      SliverToBoxAdapter(child: SizedBox(height: smallSpacing)),
                      const SliverToBoxAdapter(child: RepaintBoundary(child: QuickActionsList())),
                      SliverToBoxAdapter(child: SizedBox(height: sectionSpacing)),
                      if (!isFS && showEndMyDay) ...[
                        SliverToBoxAdapter(child: SizedBox(height: buttonPadding)),
                        SliverToBoxAdapter(child: _buildEndMyDayButton()),
                        SliverToBoxAdapter(child: SizedBox(height: sectionSpacing)),
                      ],
                    ] else ...[
                      // Non-FS: rearranged order
                      const SliverToBoxAdapter(child: RepaintBoundary(child: QuarryComponents())),
                      SliverToBoxAdapter(child: SizedBox(height: sectionSpacing)),
                      SliverToBoxAdapter(child: Text("Quick Actions", style: AppTextStyles.bodyTitleText)),
                      SliverToBoxAdapter(child: SizedBox(height: smallSpacing)),
                      const SliverToBoxAdapter(child: RepaintBoundary(child: QuickActionsList())),
                      SliverToBoxAdapter(child: SizedBox(height: sectionSpacing)),
                      // Today's Task (CM only)
                      if (!isFS) ...[
                        SliverToBoxAdapter(
                          child: RepaintBoundary(
                            key: _tasksKey,
                            child: TasksList(showAllTasks: showAllTasks, onToggleTasks: _toggleTasks),
                          ),
                        ),
                        SliverToBoxAdapter(child: SizedBox(height: sectionSpacing)),
                      ],
                      const SliverToBoxAdapter(child: RepaintBoundary(child: SummaryContainer())),
                      if (!isFS && showEndMyDay) ...[
                        SliverToBoxAdapter(child: SizedBox(height: buttonPadding)),
                        SliverToBoxAdapter(child: _buildEndMyDayButton()),
                        SliverToBoxAdapter(child: SizedBox(height: sectionSpacing)),
                      ],
                    ],
                    // Bottom padding - only when NO sticky button is shown
                    if (!showMarkAttendance) SliverToBoxAdapter(child: SizedBox(height: buttonPadding)),
                  ],
                ),
              ),
            ),

            // Sticky Mark Attendance button
            if (showMarkAttendance)
              Padding(
                padding: EdgeInsets.all(buttonPadding).copyWith(left: horizontalPadding, right: horizontalPadding),
                child: CustomButtonStyles.fullButton(
                  onPressed: _markAttendance,
                  text: 'Mark Attendance',
                  icon: Icons.arrow_forward_ios,
                  textAlignment: TextAlign.left,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEndMyDayButton() {
    return Dismissible(
      key: const ValueKey('endMyDayButton'),
      direction: DismissDirection.startToEnd,
      background: Container(color: DynamicColors.backgroundColor),
      onDismissed: (_) => _globalEndMyDayDismissed = true,
      child: InkWell(
        onTap: _endMyDay,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: SizeConfig.getSpacing(16)),
          height: SizeConfig.getHeight(44),
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: DynamicColors.cardBackground,
            borderRadius: BorderRadius.circular(DynamicColors.cardRadius),
          ),
          child: Row(
            children: [
              Text('End My Day', style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor)),
              const Spacer(),
              SvgPicture.asset('assets/svg_icons/swipeRight.svg'),
            ],
          ),
        ),
      ),
    );
  }
}
