// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:ubl/screens/visits/tabViews/custom_visits_tab.dart';
import 'package:ubl/screens/visits/tabViews/today_visits_tab.dart';
import 'package:ubl/screens/visits/tabViews/yesterday_visits_tab.dart';

import '../../../theme/custom_appBar.dart';
import '../../theme/colors.dart';

class VisitsScreen extends StatefulWidget {
  const VisitsScreen({super.key});

  @override
  State<VisitsScreen> createState() => _VisitsScreenState();
}

class _VisitsScreenState extends State<VisitsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '',
        showBackButton: false, // Hide back button
        textColor: Colors.white,
        tabBar: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white.withOpacity(0.7),
          indicatorColor: Colors.white,
          indicatorWeight: 2,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal, fontSize: 14),
          tabs: const [
            Tab(text: "Today"),
            Tab(text: "Yesterday"),
            Tab(text: "Custom"),
          ],
        ),
      ),
      backgroundColor: DynamicColors.backgroundColor,
      body: TabBarView(
        controller: _tabController,
        children: const [TodayVisitsTab(), YesterdayVisitsTab(), CustomVisitsTab()],
      ),
    );
  }
}
