import 'package:flutter/material.dart';
import 'package:ubl/auth/auth_service.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/homepage_models/notification_model.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../theme/colors.dart';
import '../../theme/custom_padding.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int initialCount = 7;
  Set<int> readIndexes = {};
  int selectedTab = 0; // 0 for 'All', 1 for 'Mark all as read'

  @override
  Widget build(BuildContext context) {
    final isFS = AuthService.isFS;
    final userNotifications = isFS ? allFSNotifications : allCMNotifications;

    return Scaffold(
      appBar: const CustomAppBar(title: "Notifications"),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTab = 0;
                          initialCount = userNotifications.length;
                        });
                      },
                      child: Text('All', style: AppTextStyles.secondarytitleText),
                    ),
                    SizedBox(width: 5.width),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTab = 1;
                          readIndexes = userNotifications.asMap().keys.toSet();
                        });
                      },
                      child: Text('Mark all as read', style: AppTextStyles.secondarytitleText),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Container(
                      width: 5.width,
                      height: 3,
                      decoration: BoxDecoration(
                        color: selectedTab == 0 ? const Color(0xFF1F36C7) : Colors.transparent,
                        borderRadius: BorderRadius.circular(1.5),
                      ),
                    ),
                    SizedBox(width: 5.width),
                    Container(
                      width: 25.width,
                      height: 3,
                      decoration: BoxDecoration(
                        color: selectedTab == 1 ? const Color(0xFF1F36C7) : Colors.transparent,
                        borderRadius: BorderRadius.circular(1.5),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: initialCount.clamp(0, userNotifications.length),
                itemBuilder: (context, index) {
                  var notification = userNotifications[index];
                  bool isRead = readIndexes.contains(index);

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        readIndexes.add(index);
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      width: double.infinity,
                      height: 10.height,
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: ShapeDecoration(
                              color: isRead ? Colors.white : const Color(0xFF1F36C7),
                              shape: const OvalBorder(),
                              shadows: const [],
                            ),
                          ),
                          const SizedBox(width: 10),
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: const Color(0xFF1A1A1A),
                            backgroundImage: const AssetImage('assets/images/user.jpg'),
                            onBackgroundImageError: (_, _) {},
                          ),
                          const SizedBox(width: 16),
                          Flexible(child: Text(notification.title, style: AppTextStyles.secondaryText)),
                          const SizedBox(width: 16),
                          Text(notification.time, style: AppTextStyles.bodysubtitleText),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
