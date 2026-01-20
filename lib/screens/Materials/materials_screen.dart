// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:ubl/auth/auth_service.dart';
import 'package:ubl/screens/Materials/receive_materials_screen.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';

import '../../../models/inventory_models/inventory_count_model.dart' show allCMInventoryCounts, allFSInventoryCounts;
import 'confirm_materials_screen.dart';

class MaterialsScreen extends StatefulWidget {
  const MaterialsScreen({super.key});

  @override
  State<MaterialsScreen> createState() => _MaterialsScreenState();
}

class _MaterialsScreenState extends State<MaterialsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isFS = AuthService.isFS;
    late final userMaterials = isFS ? allFSInventoryCounts : allCMInventoryCounts;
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
            Tab(text: "Confirm Materials"),
            Tab(text: "Receive Town Materials"),
          ],
        ),
      ),
      backgroundColor: DynamicColors.backgroundColor,
      body: TabBarView(controller: _tabController, children: [ConfirmMaterialsScreen(), ReceiveMaterialsScreen()]),
    );
  }
}
