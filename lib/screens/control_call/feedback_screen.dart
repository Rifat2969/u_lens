import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../models/control_call_models/fs_feedback_model.dart';
import '../../theme/custom_buttons.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key, required this.status});

  final String status;
  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  List<FSFeedbackModel> feedbackCategories = [
    FSFeedbackModel(category: 'POSM Execution'),
    FSFeedbackModel(category: 'POSM Execution'),
    FSFeedbackModel(category: 'POSM Execution'),
    FSFeedbackModel(category: 'POSM Execution'),
    FSFeedbackModel(category: 'POSM Execution'),
    FSFeedbackModel(category: 'POSM Execution'),
  ];

  void _updateRating(int categoryIndex, int rating) {
    setState(() {
      feedbackCategories[categoryIndex].rating = rating.toDouble();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isPassed = widget.status.toLowerCase() == 'passed';
    return Scaffold(
      appBar: CustomAppBar(title: 'Provide Feedback'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Your Feedback', style: AppTextStyles.bodyTitleText.copyWith(color: DynamicColors.primaryColor)),
                  SizedBox(height: 16),

                  ListView.separated(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: feedbackCategories.length,
                    separatorBuilder: (context, index) => SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return _buildCategoryWithStars(feedbackCategories[index], index);
                    },
                  ),
                  Divider(color: Color(0xFFB4CCF4)),
                  SizedBox(height: 1.height),
                  Row(
                    children: [
                      Expanded(child: Text('Overall Rating', style: AppTextStyles.bodysubtitleText)),
                      _buildOverallRatingStars(),
                    ],
                  ),
                  SizedBox(height: 1.height),
                  Divider(color: Color(0xFFB4CCF4)),
                  SizedBox(height: 1.height),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                        width: 82,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: ShapeDecoration(
                          color: isPassed ? const Color(0xFFACF7B6) : Color(0xFFDF1037),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: Opacity(
                          opacity: 0.70,
                          child: Text(
                            isPassed ? 'Pass' : 'Fail',
                            style: TextStyle(
                              color: isPassed ? const Color(0xFF004700) : Colors.white,
                              fontSize: 12,
                              fontFamily: 'Fustat',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 3.height),
            Text(
              'Feedback for CM (Optional)',
              style: TextStyle(
                color: const Color(0xFF464892),
                fontSize: 14,
                fontFamily: 'Archivo',
                fontWeight: FontWeight.w600,
                height: 1.43,
                letterSpacing: 0.28,
              ),
            ),
            SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              clipBehavior: Clip.antiAlias,
              child: Container(
                height: 14.height,
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(width: 2, color: const Color(0xFF464892)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: TextField(
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                  decoration: InputDecoration(
                    hintText: 'Wright here',
                    hintStyle: TextStyle(
                      color: const Color(0xFF48484A),
                      fontSize: 14,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w400,
                      height: 1.71,
                      letterSpacing: 0.14,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(text: 'Done', onPressed: () {}),
      ),
    );
  }

  Widget _buildOverallRatingStars() {
    double overallRating = _calculateOverallRating();
    return Row(
      children: List.generate(3, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 2),
          child: Icon(
            index + 1 <= overallRating ? Icons.star : (index < overallRating ? Icons.star_half : Icons.star_outline),
            color: DynamicColors.primaryColor,
            size: 24,
          ),
        );
      }),
    );
  }

  double _calculateOverallRating() {
    if (feedbackCategories.isEmpty) return 0.0;
    double totalRating = feedbackCategories.fold(0.0, (sum, item) => sum + item.rating);
    return totalRating / feedbackCategories.length;
  }

  Widget _buildCategoryWithStars(FSFeedbackModel feedback, int categoryIndex) {
    return Row(
      children: [
        Expanded(child: Text(feedback.category, style: AppTextStyles.bodysubtitleText)),
        SizedBox(width: 12),
        Row(
          children: List.generate(3, (index) {
            return GestureDetector(
              onTap: () {
                _updateRating(categoryIndex, index + 1);
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 2),
                child: Icon(
                  index < feedback.rating ? Icons.star : Icons.star_outline,
                  color: DynamicColors.primaryColor,
                  size: 24,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
