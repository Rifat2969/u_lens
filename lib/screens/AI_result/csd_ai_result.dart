import 'dart:io';

import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/ai_result_model/compliance_report_model.dart';
import 'package:ubl/models/ai_result_model/product_accuracy_model.dart' show allProductAccuracyList;
import 'package:ubl/models/visit_call_models/product_category_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/text_styles.dart';
import 'package:ubl/utils/image_picker_utils.dart' show ImagePickerUtils;

class CsdAiResult extends StatefulWidget {
  final Map<int, int> retakeCounts;
  final Map<int, String> retakeButtonTexts;
  final List<File?> galleryPhotos;

  final void Function(int index, int newCount, int taskIndex) updateRetakeCount;
  final void Function(int index, String newText, int taskIndex) updateRetakeButtonText;
  final void Function(int index, File image) onGalleryPhotoSelected;

  const CsdAiResult({
    super.key,
    required this.retakeCounts,
    required this.retakeButtonTexts,
    required this.galleryPhotos,
    required this.updateRetakeCount,
    required this.updateRetakeButtonText,
    required this.onGalleryPhotoSelected,
  });

  @override
  State<CsdAiResult> createState() => _CsdAiResultState();
}

class _CsdAiResultState extends State<CsdAiResult> {
  late ComplianceReportModel _selectedComplianceReport;
  late final List<ProductCategoryModel> _productCategories;

  @override
  void initState() {
    super.initState();
    if (allComplianceReports.isNotEmpty) {
      _selectedComplianceReport = allComplianceReports.first;
    }
    _productCategories = ProductCategoryModel.dummyList();
  }

  @override
  Widget build(BuildContext context) {
    // Refactored: All product categories inside a single main container with background color
    final remark = widget.retakeButtonTexts[0] ?? 'Retake';
    final isRemarkSelected = (remark != 'Retake' && remark != 'Challenge');
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 20),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: DynamicColors.backgroundColor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ..._productCategories.asMap().entries.map((entry) {
            final index = entry.key;
            final category = entry.value;
            return Padding(
              padding: EdgeInsets.only(bottom: index == _productCategories.length - 1 ? 0 : 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Row(
                        children: [
                          Text(
                            "Display Name: ",
                            style: AppTextStyles.bodysubtitleText.copyWith(
                              color: DynamicColors.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            category.name,
                            style: TextStyle(
                              color: const Color(0xFF48484A),
                              fontSize: 13,
                              fontFamily: 'Fustat',
                              fontWeight: FontWeight.w400,
                              height: 2.15,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Text(
                            "Status: ",
                            style: TextStyle(
                              color: DynamicColors.primaryColor,
                              fontSize: 12,
                              fontFamily: 'Fustat',
                              fontWeight: FontWeight.w600,
                              height: 2.33,
                            ),
                          ),
                          Text(
                            _selectedComplianceReport.status,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: _selectedComplianceReport.status.toLowerCase() == 'failed'
                                  ? Color(0xFFDF1037)
                                  : _selectedComplianceReport.status.toLowerCase() == 'success'
                                  ? Colors.green
                                  : Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 50.width,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text(
                                  'Display Remarks:',
                                  style: AppTextStyles.bodysubtitleText.copyWith(fontWeight: FontWeight.w600),
                                ),
                                const Text(''),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                Text(
                                  "Overall compliance: ",
                                  style: AppTextStyles.bodysubtitleText.copyWith(fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  "${_selectedComplianceReport.overallCompliance}%",
                                  style: AppTextStyles.bodysubtitleText.copyWith(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                Text(
                                  "Planogram Adherence: ",
                                  style: AppTextStyles.bodysubtitleText.copyWith(fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  _selectedComplianceReport.planogramAdherence,
                                  style: TextStyle(
                                    color: const Color(0xFF34C759),
                                    fontSize: 12,
                                    fontFamily: 'Fustat',
                                    fontWeight: FontWeight.w600,
                                    height: 2.33,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                Text(
                                  "Exclusivity: ",
                                  style: AppTextStyles.bodysubtitleText.copyWith(fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  _selectedComplianceReport.exclusivity,
                                  style: AppTextStyles.bodysubtitleText.copyWith(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                Text(
                                  "Variant Wise Compliance: ",
                                  style: AppTextStyles.bodysubtitleText.copyWith(fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  "${_selectedComplianceReport.variantWiseCompliance}%",
                                  style: AppTextStyles.bodysubtitleText.copyWith(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      if (index == 0)
                        InkWell(
                          onTap: () async {
                            final currentText = widget.retakeButtonTexts[0] ?? 'Retake';
                            final isRemarkSelected = currentText != 'Retake' && currentText != 'Challenge';
                            if (isRemarkSelected || currentText == 'Challenge') {
                              await showModalBottomSheet(
                                context: context,
                                backgroundColor: Colors.transparent,
                                isScrollControlled: true,
                                builder: (_) {
                                  return FractionallySizedBox(
                                    heightFactor: 0.4,
                                    child: Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          const SizedBox(height: 16),
                                          Column(
                                            children: [
                                              for (var remarkOption in ['Remark1', 'Remark2', 'Remark3', 'Remark4'])
                                                Column(
                                                  children: [
                                                    const Divider(color: Color(0xFFB4CCF4), height: 1),
                                                    GestureDetector(
                                                      onTap: () {
                                                        widget.updateRetakeButtonText(0, remarkOption, 0);
                                                        Navigator.pop(context);
                                                      },
                                                      child: Container(
                                                        width: double.infinity,
                                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                                        alignment: Alignment.center,
                                                        child: Text(
                                                          remarkOption,
                                                          style: const TextStyle(
                                                            color: Color(0xFF48484A),
                                                            fontSize: 16,
                                                            fontFamily: 'Fustat',
                                                            fontWeight: FontWeight.w400,
                                                            height: 1.50,
                                                            letterSpacing: 0.16,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    const Divider(color: Color(0xFFB4CCF4), height: 1),
                                                  ],
                                                ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                              setState(() {});
                            } else if (currentText == 'Retake') {
                              final File? image = await ImagePickerUtils.showImageSourceBottomSheet(context);
                              if (image != null) {
                                widget.updateRetakeCount(0, (widget.retakeCounts[0] ?? 0) + 1, 0);
                                if ((widget.retakeCounts[0] ?? 0) >= 3) {
                                  widget.updateRetakeButtonText(0, 'Challenge', 0);
                                }
                              }
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            alignment: Alignment.center,
                            height: 3.5.height,
                            decoration: ShapeDecoration(
                              color: isRemarkSelected
                                  ? const Color(0xFF8D8D94)
                                  : (widget.retakeButtonTexts[0] ?? 'Retake') == 'Challenge'
                                  ? Color(0xFFD8352F)
                                  : const Color(0xBCFF8B85),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  widget.retakeButtonTexts[0] ?? 'Retake',
                                  style: TextStyle(
                                    color: isRemarkSelected
                                        ? Colors.white
                                        : (widget.retakeButtonTexts[0] ?? 'Retake') == 'Challenge'
                                        ? Colors.white
                                        : const Color(0xFFDF1037),
                                    fontSize: 12,
                                    fontFamily: 'Fustat',
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                if (isRemarkSelected) ...[
                                  const SizedBox(width: 6),
                                  Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 18),
                                ],
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 2.height),
                  Builder(
                    builder: (context) {
                      final totalPlannedQty = allProductAccuracyList.fold<int>(0, (sum, item) => sum + item.plannedQty);
                      final totalVisibleQty = allProductAccuracyList.fold<int>(0, (sum, item) => sum + item.visibleQty);
                      return Container(
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: Colors.white),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                              child: Row(
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      'SKUs Name',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 10,
                                        color: const Color(0xFF48484A),
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Planned Qty',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 10,
                                        color: const Color(0xFF48484A),
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Visible Qty',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 10,
                                        color: const Color(0xFF48484A),
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Accuracy',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 10,
                                        color: const Color(0xFF48484A),
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            ...allProductAccuracyList.map((accuracyItem) {
                              return Container(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        accuracyItem.productName,
                                        style: const TextStyle(
                                          color: Color(0xFF48484A),
                                          fontSize: 10,
                                          fontFamily: 'Fustat',
                                          fontWeight: FontWeight.w400,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        accuracyItem.plannedQty.toString(),
                                        style: const TextStyle(
                                          color: Color(0xFF48484A),
                                          fontSize: 10,
                                          fontFamily: 'Fustat',
                                          fontWeight: FontWeight.w400,
                                        ),
                                        maxLines: 1,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        accuracyItem.visibleQty.toString(),
                                        style: const TextStyle(
                                          color: Color(0xFF48484A),
                                          fontSize: 10,
                                          fontFamily: 'Fustat',
                                          fontWeight: FontWeight.w400,
                                        ),
                                        maxLines: 1,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        '${accuracyItem.accuracy.toStringAsFixed(0)}%',
                                        style: const TextStyle(
                                          color: Color(0xFF48484A),
                                          fontSize: 10,
                                          fontFamily: 'Fustat',
                                          fontWeight: FontWeight.w400,
                                        ),
                                        maxLines: 1,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                            // Shelf Talker row aligned with table columns
                            Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 10, bottom: 10),
                                    child: Text(
                                      'Shelf Talker',
                                      style: TextStyle(
                                        color: const Color(0xFF464892),
                                        fontSize: 10,
                                        fontFamily: 'Fustat',
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    '', // Planned Qty column empty
                                    style: TextStyle(fontSize: 10, color: Colors.transparent),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(right: 10, bottom: 10),
                                    child: Text(
                                      'Yes', // Visible Qty column
                                      style: TextStyle(
                                        color: const Color(0xFF464892),
                                        fontSize: 10,
                                        fontFamily: 'Fustat',
                                        fontWeight: FontWeight.w600,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    '', // Accuracy column empty
                                    style: TextStyle(fontSize: 10, color: Colors.transparent),
                                  ),
                                ),
                              ],
                            ),
                            if (allProductAccuracyList.isNotEmpty) ...[
                              const Divider(height: 1, color: Color(0xFFB4CCF4)),
                              Container(
                                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        'Total:',
                                        style: const TextStyle(
                                          color: Color(0xFF48484A),
                                          fontSize: 10,
                                          fontFamily: 'Fustat',
                                          fontWeight: FontWeight.w600,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        totalPlannedQty.toString(),
                                        style: const TextStyle(
                                          color: Color(0xFF48484A),
                                          fontSize: 10,
                                          fontFamily: 'Fustat',
                                          fontWeight: FontWeight.w600,
                                        ),
                                        maxLines: 1,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        totalVisibleQty.toString(),
                                        style: const TextStyle(
                                          color: Color(0xFF48484A),
                                          fontSize: 10,
                                          fontFamily: 'Fustat',
                                          fontWeight: FontWeight.w600,
                                        ),
                                        maxLines: 1,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    const Expanded(
                                      child: Text('', style: TextStyle(fontSize: 10), textAlign: TextAlign.center),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
