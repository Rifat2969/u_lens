import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ubl/models/visit_call_models/store_details_model.dart' show StoreDetailsModel;
import 'package:ubl/models/visit_call_models/visit_call_area_model.dart';
import 'package:ubl/screens/visit_call/share_of_sachet_screen.dart';
import 'package:ubl/screens/visit_call/share_of_shelf.dart';
import 'package:ubl/screens/visit_call/task_confrimation_screen.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_buttons.dart';

import '../../../theme/colors.dart';
import '../../../theme/text_styles.dart' show AppTextStyles;
import '../../theme/custom_padding.dart';
import 'POSM_categories_screen.dart';
import 'category_shelf_display_screen.dart' show CategoryShelfDisplayScreen;

class TaskExecutionScreen extends StatefulWidget {
  const TaskExecutionScreen({super.key, required this.store, this.appBarTitle});
  final StoreDetailsModel store;
  final String? appBarTitle;

  @override
  State<TaskExecutionScreen> createState() => _TaskExecutionScreenState();
}

class _TaskExecutionScreenState extends State<TaskExecutionScreen> with TickerProviderStateMixin {
  final bool _showDetails = false;
  Map<int, bool> taskCompleted = {};

  @override
  Widget build(BuildContext context) {
    final store = widget.store;

    final allCompleted = allTasks.asMap().keys.every((index) => taskCompleted[index] == true);

    return Scaffold(
      appBar: CustomAppBarWithDate(
        title: '${widget.appBarTitle}(${store.outletCode})',
        date: 'Channel: ${store.channel}',
      ),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListView.builder(
                shrinkWrap: true,
                itemCount: allTasks.length,
                itemBuilder: (context, index) {
                  var taskDetails = allTasks[index];
                  bool completed = taskCompleted[index] ?? false;
                  return InkWell(
                    onTap: () async {
                      if (index == 0) {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => CategoryShelfDisplayScreen(store: widget.store)),
                        );
                        if (result == true) setState(() => taskCompleted[index] = true);
                      } else if (index == 1) {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => POSMCategoriesScreen(store: widget.store)),
                        );
                        if (result == true) setState(() => taskCompleted[index] = true);
                      } else if (index == 2) {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ShareOfShelf(store: widget.store)),
                        );
                        if (result == true) setState(() => taskCompleted[index] = true);
                      } else if (index == 3) {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ShareOfSachetScreen(store: widget.store)),
                        );
                        if (result == true) setState(() => taskCompleted[index] = true);
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.all(20),
                      margin: EdgeInsets.symmetric(vertical: 5),
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                taskDetails.task,
                                style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
                              ),
                              Text(taskDetails.requirements, style: AppTextStyles.bodysubtitleText),
                            ],
                          ),
                          const Spacer(),
                          completed
                              ? SvgPicture.asset('assets/svg_icons/check.svg', color: Color(0xFF00C853))
                              : const Icon(Icons.arrow_forward_ios, size: 18, color: DynamicColors.primaryColor),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).viewInsets.bottom + 30),
        child: Opacity(
          opacity: allCompleted ? 1.0 : 0.5,
          child: CustomButtonStyles.fullButton(
            onPressed: () {
              if (allCompleted) {
                Navigator.push(context, MaterialPageRoute(builder: (context) => TaskConfrimationScreen()));
              }
            },
            text: "Continue",
          ),
        ),
      ),
    );
  }
}
