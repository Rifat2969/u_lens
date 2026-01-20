import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/text_styles.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.backgroundColor,
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              backgroundColor: Colors.transparent,
              isScrollControlled: true,
              builder: (_) {
                return FractionallySizedBox(
                  heightFactor: 0.6,
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 20.width,
                          height: 4,
                          decoration: ShapeDecoration(
                            color: const Color(0xFFDEDEDE),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                        ),
                        SizedBox(height: 15.height),

                        SizedBox(height: 3.height),
                        Text(
                          'From Pending to Upload : 0',
                          style: TextStyle(
                            color: const Color(0xFF48484A),
                            fontSize: 20,
                            fontFamily: 'Archivo',
                            fontWeight: FontWeight.w600,
                            height: 1.20,
                            letterSpacing: 0.20,
                          ),
                        ),
                        SizedBox(height: 3.height),

                        Text(
                          'Image Pending to Upload : 1',
                          style: TextStyle(
                            color: const Color(0xFF48484A),
                            fontSize: 20,
                            fontFamily: 'Archivo',
                            fontWeight: FontWeight.w600,
                            height: 1.20,
                            letterSpacing: 0.20,
                          ),
                        ),
                        SizedBox(height: 6.height),
                        Container(width: 50.width, height: 1, color: Colors.black26),
                        SizedBox(height: 1.height),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Retry',
                              style: AppTextStyles.secondaryText.copyWith(
                                color: Color(0xA530D158),
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                            ),
                            SizedBox(width: 20.width),
                            Text(
                              'Done',
                              style: AppTextStyles.secondaryText.copyWith(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF5482CC),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
          child: Text('Upload'),
        ),
      ),
    );
  }
}
