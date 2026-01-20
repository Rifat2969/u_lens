import 'dart:io';

import 'package:flutter/material.dart';
import 'package:ubl/models/visit_call_models/product_category_model.dart';
import 'package:ubl/theme/colors.dart';

import '../../extention/number_exe.dart';
import '../../models/ai_result_model/sos_ai_result_model.dart';
import '../../utils/image_picker_utils.dart';

class SosAiResult extends StatefulWidget {
  final Map<int, int> retakeCounts;
  final Map<int, String> retakeButtonTexts;
  final List<File?> galleryPhotos;

  final void Function(int index, int newCount, int taskIndex) updateRetakeCount;
  final void Function(int index, String newText, int taskIndex) updateRetakeButtonText;
  final void Function(int index, File image) onGalleryPhotoSelected;

  const SosAiResult({
    super.key,
    required this.retakeCounts,
    required this.retakeButtonTexts,
    required this.galleryPhotos,
    required this.updateRetakeCount,
    required this.updateRetakeButtonText,
    required this.onGalleryPhotoSelected,
  });

  @override
  State<SosAiResult> createState() => _SosAiResultState();
}

class _SosAiResultState extends State<SosAiResult> {
  late final List<ProductCategoryModel> _productCategories;
  late final List<CompanyShelfModel> _companyShelfList;

  @override
  void initState() {
    super.initState();
    _productCategories = ProductCategoryModel.dummyList();
    final companyShelfMap = CompanyShelfModel.dummyListByCategory();
    _companyShelfList = companyShelfMap.values.expand((list) => list).toList();
  }

  Widget _buildCategoryHeader(String name) {
    return Padding(
      padding: const EdgeInsets.only(left: 5),
      child: Row(
        children: [
          Text(
            "Category: ",
            style: TextStyle(
              color: const Color(0xFF464892),
              fontSize: 10,
              fontFamily: 'Fustat',
              fontWeight: FontWeight.w600,
              height: 2.80,
            ),
          ),
          Text(
            name,
            style: TextStyle(
              color: const Color(0xFF464892),
              fontSize: 10,
              fontFamily: 'Fustat',
              fontWeight: FontWeight.w600,
              height: 2.80,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompanyShelfTable(List<CompanyShelfModel> data) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10, left: 5, right: 5),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          // ===== HEADER ROW =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    child: Text(
                      maxLines: 2,
                      'Company Name',
                      style: TextStyle(
                        color: const Color(0xFF48484A),
                        fontSize: 10,
                        fontFamily: 'Fustat',
                        fontWeight: FontWeight.w600,
                        height: 1.40,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Brand',
                    style: TextStyle(
                      color: const Color(0xFF48484A),
                      fontSize: 10,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w600,
                      height: 1.40,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Min. Qty',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF48484A),
                      fontSize: 10,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w600,
                      height: 1.40,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Visible Qty',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF48484A),
                      fontSize: 10,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w600,
                      height: 1.40,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Shelving Norm',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF48484A),
                      fontSize: 10,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w600,
                      height: 1.40,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 5),
          const Divider(height: 1, thickness: 1, color: Color(0xFFB4CCF4)),
          SizedBox(height: 5),

          // ===== DATA ROWS =====
          ...data.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          item.companyName,
                          maxLines: 2,
                          style: const TextStyle(
                            color: Color(0xFF48484A),
                            fontSize: 10,
                            fontFamily: 'Fustat',
                            fontWeight: FontWeight.w600,
                            height: 1.40,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          item.brand,
                          maxLines: 2,
                          style: const TextStyle(
                            color: Color(0xFF48484A),
                            fontSize: 10,
                            fontFamily: 'Fustat',
                            fontWeight: FontWeight.w600,
                            height: 1.40,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          item.minQty?.toString() ?? 'N/A',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF48484A),
                            fontSize: 10,
                            fontFamily: 'Fustat',
                            fontWeight: FontWeight.w600,
                            height: 1.40,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          item.visibleQty.toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF48484A),
                            fontSize: 10,
                            fontFamily: 'Fustat',
                            fontWeight: FontWeight.w600,
                            height: 1.40,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          item.shelvingNorm ?? 'N/A',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF48484A),
                            fontSize: 10,
                            fontFamily: 'Fustat',
                            fontWeight: FontWeight.w600,
                            height: 1.40,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 5),

                // ===== ROW DIVIDER (skip last row) =====
                if (index != data.length - 1) const Divider(height: 1, thickness: 0.8, color: Color(0xFFB4CCF4)),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildOverallResultTable() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(color: Color(0xFFB4CCF4), borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5, right: 10, left: 10),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    'Category Name',
                    style: TextStyle(
                      color: const Color(0xFF48484A),
                      fontSize: 10,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w600,
                      height: 2.80,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'UBL',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF48484A),
                      fontSize: 10,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w600,
                      height: 2.80,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    'Competitor',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF48484A),
                      fontSize: 10,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w600,
                      height: 2.80,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: Colors.white),
          ..._productCategories.asMap().entries.map((entry) {
            final index = entry.key;
            final category = entry.value;

            final data = _getShelfForCategory(category.name);
            final ubl = _ublVisibleQty(data);
            final total = _totalVisibleQty(data);
            final ublPct = total == 0 ? 0 : ((ubl / total) * 100).round();
            final compPct = 100 - ublPct;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          category.name,
                          style: TextStyle(
                            color: const Color(0xFF48484A),
                            fontSize: 10,
                            fontFamily: 'Fustat',
                            fontWeight: FontWeight.w400,
                            height: 2.80,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '$ublPct%',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF48484A),
                            fontSize: 10,
                            fontFamily: 'Fustat',
                            fontWeight: FontWeight.w400,
                            height: 2.80,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '$compPct%',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF48484A),
                            fontSize: 10,
                            fontFamily: 'Fustat',
                            fontWeight: FontWeight.w400,
                            height: 2.80,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // White divider between rows (skip last)
                if (index != _productCategories.length - 1) const Divider(height: 1, thickness: 1, color: Colors.white),
              ],
            );
          }),
        ],
      ),
    );
  }

  Map<String, List<CompanyShelfModel>> _companyShelfByCategory() {
    return CompanyShelfModel.dummyListByCategory();
  }

  List<CompanyShelfModel> _getShelfForCategory(String categoryName) {
    final map = _companyShelfByCategory();
    return map[categoryName] ?? <CompanyShelfModel>[];
  }

  int _ublVisibleQty(List<CompanyShelfModel> list) {
    return list.fold<int>(
      0,
      (sum, item) => sum + (item.companyName.toLowerCase().contains('ubl') ? item.visibleQty : 0),
    );
  }

  int _totalVisibleQty(List<CompanyShelfModel> list) {
    return list.fold<int>(0, (sum, item) => sum + item.visibleQty);
  }

  @override
  Widget build(BuildContext context) {
    final currentText = widget.retakeButtonTexts[1] ?? 'Retake';
    final isRemark = currentText != 'Retake' && currentText != 'Challenge';
    return Container(
      decoration: ShapeDecoration(
        color: DynamicColors.backgroundColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Column(
        children: [
          ..._productCategories.asMap().entries.map((entry) {
            final index = entry.key;
            final category = entry.value;
            final data = _getShelfForCategory(category.name);
            return Column(
              children: [
                Row(
                  children: [
                    _buildCategoryHeader(category.name),
                    Spacer(),
                    if (index == 1)
                      InkWell(
                        onTap: () async {
                          final currentText = widget.retakeButtonTexts[1] ?? 'Retake';
                          final isRemark = currentText != 'Retake' && currentText != 'Challenge';
                          if (currentText == 'Retake') {
                            final File? image = await ImagePickerUtils.showImageSourceBottomSheet(context);
                            if (image != null) {
                              widget.updateRetakeCount(1, (widget.retakeCounts[1] ?? 0) + 1, 1);
                              if ((widget.retakeCounts[1] ?? 0) >= 3) {
                                widget.updateRetakeButtonText(1, 'Challenge', 1);
                              }
                            }
                          } else if (currentText == 'Challenge' || isRemark) {
                            showModalBottomSheet(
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
                                            for (var remark in [
                                              'rehfhgfhjhjhbjhbmark1',
                                              'remark2',
                                              'remark3',
                                              'remark4',
                                            ])
                                              Column(
                                                children: [
                                                  const Divider(color: Color(0xFFB4CCF4), height: 1),
                                                  GestureDetector(
                                                    onTap: () {
                                                      widget.updateRetakeButtonText(1, remark, 1);
                                                      Navigator.pop(context);
                                                    },
                                                    child: Container(
                                                      width: double.infinity,
                                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                                      alignment: Alignment.center,
                                                      child: Text(
                                                        remark,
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
                          }
                        },
                        child: Container(
                          margin: EdgeInsetsGeometry.only(right: 5, bottom: 10, top: 10),
                          alignment: Alignment.center,
                          height: 3.5.height,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: ShapeDecoration(
                            color: isRemark
                                ? const Color(0xFF8D8D94)
                                : currentText == 'Challenge'
                                ? const Color(0xFFD8352F)
                                : const Color(0xBCFF8B85),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                currentText,
                                style: TextStyle(
                                  color: isRemark || currentText == 'Challenge'
                                      ? Colors.white
                                      : const Color(0xFFDF1037),
                                  fontSize: 12,
                                  fontFamily: 'Fustat',
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (isRemark) ...[
                                const SizedBox(width: 6),
                                const Icon(Icons.keyboard_arrow_down, size: 18, color: Colors.white),
                              ],
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
                if (data.isNotEmpty) _buildCompanyShelfTable(data),
              ],
            );
          }),
          _buildOverallResultTable(),
        ],
      ),
    );
  }
}
