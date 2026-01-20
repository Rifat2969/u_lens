import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/route/tasks_count_model.dart';
import 'package:ubl/screens/route/store_selection_screen.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

class MarketSelectionScreen extends StatefulWidget {
  final String title;
  final String counts;
  const MarketSelectionScreen({super.key, required this.title, required this.counts});

  @override
  State<MarketSelectionScreen> createState() => _MarketSelectionScreenState();
}

class _MarketSelectionScreenState extends State<MarketSelectionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: widget.title),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: alltasksCount.length,
          itemBuilder: (context, index) {
            var taskCount = alltasksCount[index];
            return InkWell(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => StoreSelectionScreen()));
              },
              child: Container(
                padding: EdgeInsets.all(15),
                margin: EdgeInsets.symmetric(vertical: 8),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text('${widget.title} Bazar', style: AppTextStyles.bodyTitleText),
                        Spacer(),
                        Text('${widget.counts}/30 outlets', style: AppTextStyles.bodyTitleText),
                      ],
                    ),
                    SizedBox(height: 2.height),
                    Wrap(
                      alignment: WrapAlignment.start,
                      spacing: 62,
                      children: [
                        _buildDataItem('DA', taskCount.da.toString()),
                        _buildDataItem('P', taskCount.p.toString()),
                        _buildDataItem('FAT', taskCount.fat.toString()),
                        _buildDataItem('QPDS', taskCount.qpds.toString()),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDataItem(String label, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: AppTextStyles.bodysubtitleText),
        SizedBox(width: 4),
        Text(value, style: AppTextStyles.bodysubtitleText),
      ],
    );
  }
}
