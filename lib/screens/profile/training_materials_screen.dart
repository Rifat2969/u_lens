import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/profile_models/training_materials_model.dart';

import '../../../theme/colors.dart';
import '../../../theme/custom_appBar.dart' show CustomAppBar;
import '../../../theme/text_styles.dart' show AppTextStyles;
import '../training_materials/quiz_type_selection_screen.dart';

class TrainingMaterialsScreen extends StatefulWidget {
  const TrainingMaterialsScreen({super.key});

  @override
  State<TrainingMaterialsScreen> createState() => _TrainingMaterialsScreenState();
}

class _TrainingMaterialsScreenState extends State<TrainingMaterialsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Training Materials'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              itemCount: allTrainingMaterials.length,
              itemBuilder: (context, index) {
                var trainingMaterials = allTrainingMaterials[index];

                return InkWell(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => QuizTypeSelectionScreen()));
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    width: 100.width,
                    height: 11.height,
                    margin: EdgeInsets.only(bottom: 2.height),
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 17.width,
                          height: 8.height,
                          decoration: ShapeDecoration(
                            shape: RoundedRectangleBorder(
                              side: BorderSide(width: 1, color: DynamicColors.primaryColor),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Center(child: _getImageForIndex(index)),
                        ),
                        SizedBox(width: 3.width),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                trainingMaterials.title,
                                style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
                              ),
                              Text(
                                '${trainingMaterials.type} - ${trainingMaterials.duration}',
                                style: AppTextStyles.bodysubtitleText,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _getImageForIndex(int index) {
    if (index == 0) {
      return Image.asset('assets/images/displayStand.png', height: 40);
    } else if (index == 1) {
      return Image.asset('assets/images/manuals.png', height: 40);
    } else if (index == 2) {
      return Image.asset('assets/images/image.png', height: 40);
    } else if (index == 3) {
      return Image.asset('assets/images/headphone.png', height: 40);
    } else {
      return Image.asset('assets/images/displayStand.png', height: 40);
    }
  }
}
