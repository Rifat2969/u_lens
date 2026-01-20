// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/screens/profile/profile.dart';
import 'package:ubl/screens/reports/reports_screen.dart';
import 'package:ubl/screens/teams/teams_update.dart';
import 'package:ubl/screens/visits/tabViews/today_visits_tab.dart';
import 'package:ubl/screens/visits/visits_screen.dart';

import '../auth/auth_service.dart';
import '../models/navBar/nav_bar_model.dart';
import '../theme/colors.dart';
import 'Materials/materials_screen.dart';
import 'homepage/home_screen.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key});
  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int _selectedIndex = 0;
  final isFS = AuthService.isFS;

  late final List<Widget> _screens = <Widget>[
    const HomeScreen(),
    isFS ? TodayVisitsTab() : MaterialsScreen(),
    isFS ? TeamsUpdate() : VisitsScreen(),
    const ReportsScreen(),
    const Profile(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final navItems = isFS ? NavBarModel.navItemsFS : NavBarModel.navItemsCM;

    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SafeArea(
            bottom: false,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.only(top: 10, bottom: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(navItems.length, (index) {
                  final item = navItems[index];
                  final bool isSelected = index == _selectedIndex;
                  final Color iconColor = isSelected ? DynamicColors.primaryColor : const Color(0xFF626265);
                  return Expanded(
                    child: InkWell(
                      onTap: () => _onItemTapped(index),
                      splashColor: DynamicColors.primaryColor.withOpacity(0.1),
                      highlightColor: Colors.transparent,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isSelected)
                            Container(
                              width: 58,
                              height: 32,
                              padding: const EdgeInsets.all(4),
                              clipBehavior: Clip.antiAlias,
                              decoration: ShapeDecoration(
                                color: const Color(0xFFDAF4FF),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
                              ),
                              child: SvgPicture.asset(
                                item.icon,
                                color: iconColor,
                                width: index == 0 ? 18 : 20,
                                height: index == 0 ? 18 : 20,
                              ),
                            )
                          else
                            SizedBox(
                              height: 32,
                              child: Center(
                                child: SvgPicture.asset(
                                  item.icon,
                                  color: iconColor,
                                  width: index == 0 ? 18 : 20,
                                  height: index == 0 ? 18 : 20,
                                ),
                              ),
                            ),
                          const SizedBox(height: 4),
                          Text(
                            item.label,
                            style: const TextStyle(color: Colors.black, fontWeight: FontWeight.normal, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
