// ignore_for_file: deprecated_member_use, fileNames

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/user/user_model.dart';
import 'package:ubl/widgets/dot_separator.dart';

import '../../../theme/text_styles.dart';
import '../../auth/auth_service.dart';
import 'notification_screen.dart';

class HomeAppBar extends StatefulWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  State<HomeAppBar> createState() => _HomeAppBarState();

  @override
  Size get preferredSize => Size.fromHeight(16.6.height);
}

class _HomeAppBarState extends State<HomeAppBar> {
  bool _isEnglish = false;

  String _getGreeting() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return 'Good morning';
    } else if (hour >= 12 && hour < 17) {
      return 'Good afternoon';
    } else {
      return 'Good evening';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFS = AuthService.isFS;
    return Container(
      height: widget.preferredSize.height,
      decoration: const BoxDecoration(
        image: DecorationImage(image: AssetImage('assets/images/homeAppBar.png'), fit: BoxFit.cover),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${_getGreeting()} ${(isFS ? fsEmployees.first.name : cmEmployees.first.name).split(' ').first}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.appbarText.copyWith(color: Colors.white),
                    ),
                    Row(
                      children: [
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'CM Code: ',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontFamily: 'Fustat',
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              TextSpan(
                                text: isFS ? fsEmployees.first.employeeId : cmEmployees.first.employeeId,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontFamily: 'Fustat',
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 3),
                        const DotSeparator.light(),
                        SizedBox(width: 3),

                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'Town: ',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontFamily: 'Fustat',
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              TextSpan(
                                text: isFS ? fsEmployees.first.territory : cmEmployees.first.territory,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontFamily: 'Fustat',
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Row(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationScreen()));
                    },
                    child: Container(
                      width: 4.3.height,
                      height: 4.3.height,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.16),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                      ),
                      child: Center(
                        child: SvgPicture.asset('assets/svg_icons/bell.svg', height: 2.height, color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),

                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        setState(() => _isEnglish = !_isEnglish);
                      },
                      child: SizedBox(
                        width: 12.width,
                        height: 2.4.height,
                        child: Stack(
                          children: [
                            // Background labels - properly aligned with thumb
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Center(
                                    child: Text(
                                      'En',
                                      style: TextStyle(
                                        color: _isEnglish ? Colors.white : Colors.white.withOpacity(0.7),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: 'Fustat',
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Center(
                                    child: Text(
                                      'Bn',
                                      style: TextStyle(
                                        color: !_isEnglish ? Colors.white : Colors.white.withOpacity(0.7),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: 'Fustat',
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            // Toggle thumb
                            AnimatedAlign(
                              duration: const Duration(milliseconds: 200),
                              alignment: _isEnglish ? Alignment.centerLeft : Alignment.centerRight,
                              child: Container(
                                width: 2.4.height,
                                height: 2.4.height,
                                decoration: const BoxDecoration(color: Color(0xFFDAF4FF), shape: BoxShape.circle),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
