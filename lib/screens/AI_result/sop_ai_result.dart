import 'dart:io';

import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/ai_result_model/posm_ai_result_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/utils/image_picker_utils.dart' show ImagePickerUtils;

class SopAiResult extends StatefulWidget {
  final Map<int, int> retakeCounts;
  final Map<int, String> retakeButtonTexts;
  final List<File?> galleryPhotos;

  final void Function(int index, int newCount, int taskIndex) updateRetakeCount;
  final void Function(int index, String newText, int taskIndex) updateRetakeButtonText;
  final void Function(int index, File image) onGalleryPhotoSelected;

  const SopAiResult({
    super.key,
    required this.retakeCounts,
    required this.retakeButtonTexts,
    required this.galleryPhotos,
    required this.updateRetakeCount,
    required this.updateRetakeButtonText,
    required this.onGalleryPhotoSelected,
  });

  @override
  State<SopAiResult> createState() => _SopAiResultState();
}

class _SopAiResultState extends State<SopAiResult> {
  @override
  Widget build(BuildContext context) {
    final posmData = PosmAiResultModel.dummy();
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: DynamicColors.backgroundColor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // AI Accuracy Display
          Container(
            padding: EdgeInsetsGeometry.only(bottom: 10),
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10, top: 10),
                      child: Row(
                        children: [
                          Text(
                            "AI Accuracy: ",
                            style: TextStyle(
                              color: const Color(0xFF464892),
                              fontSize: 12,
                              fontFamily: 'Archivo',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "${posmData.aiAccuracy.toStringAsFixed(1)}%",
                            style: TextStyle(
                              color: const Color(0xFF464892),
                              fontSize: 12,
                              fontFamily: 'Archivo',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        children: [
                          // Table Header
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16),
                                topRight: Radius.circular(16),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    'Material\'s Name',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 10,
                                      color: const Color(0xFF48484A),
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    'Input Qty',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 10,
                                      color: const Color(0xFF48484A),
                                    ),
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    'Visible Qty',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 10,
                                      color: const Color(0xFF48484A),
                                    ),
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    'Accuracy',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 10,
                                      color: const Color(0xFF48484A),
                                    ),
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Divider
                          const Divider(color: Color(0xFFB4CCF4), height: 2),

                          // Table Rows
                          ...posmData.materials.map((material) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                              decoration: BoxDecoration(),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      padding: const EdgeInsets.only(right: 4),
                                      child: Text(
                                        material.materialName,
                                        style: const TextStyle(
                                          color: Color(0xFF48484A),
                                          fontSize: 10,
                                          fontFamily: 'Fustat',
                                          fontWeight: FontWeight.w400,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      alignment: Alignment.center,
                                      child: Text(
                                        material.inputQty.toString(),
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
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      alignment: Alignment.center,
                                      child: Text(
                                        material.visibleQty.toString(),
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
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Container(
                                      alignment: Alignment.center,
                                      child: Text(
                                        material.accuracyFormatted,
                                        style: const TextStyle(
                                          color: Color(0xFF48484A),
                                          fontSize: 10,
                                          fontFamily: 'Fustat',
                                          fontWeight: FontWeight.w500,
                                        ),
                                        maxLines: 1,
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                    const SizedBox(height: 36), // space for button
                  ],
                ),
                Container(
                  margin: EdgeInsetsGeometry.only(right: 10),
                  child: Builder(
                    builder: (context) {
                      final currentText = widget.retakeButtonTexts[1] ?? 'Retake';
                      final isRemark = ['remark1', 'remark2', 'remark3', 'remark4'].contains(currentText.toLowerCase());
                      final showChallenge = currentText == 'Challenge' || isRemark;
                      final buttonColor = isRemark
                          ? const Color(0xFF8D8D94)
                          : (showChallenge ? const Color(0xFFD8352F) : const Color(0xBCFF8B85));
                      final textColor = isRemark
                          ? Colors.white
                          : (showChallenge ? Colors.white : const Color(0xFFDF1037));
                      return InkWell(
                        onTap: () async {
                          final currentText = widget.retakeButtonTexts[1] ?? 'Retake';
                          if (currentText == 'Retake') {
                            final File? image = await ImagePickerUtils.showImageSourceBottomSheet(context);
                            if (image != null) {
                              final newCount = (widget.retakeCounts[1] ?? 0) + 1;
                              widget.updateRetakeCount(1, newCount, 1);
                              if (newCount >= 3) {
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
                                            for (var remark in ['remark1', 'remark2', 'remark3', 'remark4'])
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
                          alignment: Alignment.center,
                          height: 3.5.height,
                          width: 20.width,
                          decoration: ShapeDecoration(
                            color: buttonColor,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                widget.retakeButtonTexts[1] ?? 'Retake',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 12,
                                  fontFamily: 'Fustat',
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (isRemark) ...[
                                const SizedBox(width: 4),
                                Icon(Icons.keyboard_arrow_down_outlined, color: Colors.white, size: 18),
                              ],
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

          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.only(left: 5),
            child: Text(
              'SOVM',
              style: TextStyle(
                color: const Color(0xFF1C1C1E),
                fontSize: 12,
                fontFamily: 'Archivo',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: 1.height),
          // Second Table: Type Analysis (SOVM)
          Container(
            decoration: BoxDecoration(color: Color(0xFFB4CCF4), borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                // Table Header
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                  decoration: const BoxDecoration(
                    color: Color(0xFFB4CCF4),
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(
                          'Type',
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10, color: const Color(0xFF48484A)),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.left,
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          'Presence\nCount',
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10, color: const Color(0xFF48484A)),
                          maxLines: 2,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          'SOVM by\nCount(%)',
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10, color: const Color(0xFF48484A)),
                          maxLines: 2,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          'SOVM by\nSurface(%)',
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10, color: const Color(0xFF48484A)),
                          maxLines: 2,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),

                // Divider
                const Divider(color: Colors.white, height: 2),

                // Table Rows
                ...posmData.typeAnalysis.map((typeItem) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                    decoration: BoxDecoration(),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Container(
                            alignment: Alignment.center,
                            child: Text(
                              typeItem.type,
                              style: const TextStyle(
                                color: Color(0xFF48484A),
                                fontSize: 10,
                                fontFamily: 'Fustat',
                                fontWeight: FontWeight.w400,
                              ),
                              maxLines: 2,
                              textAlign: TextAlign.left,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Container(
                            alignment: Alignment.center,
                            child: Text(
                              typeItem.presenceCount.toString(),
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
                        ),
                        Expanded(
                          flex: 2,
                          child: Container(
                            alignment: Alignment.center,
                            child: Text(
                              typeItem.sovmByCountFormatted,
                              style: const TextStyle(
                                color: Color(0xFF48484A),
                                fontSize: 10,
                                fontFamily: 'Fustat',
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Container(
                            alignment: Alignment.center,
                            child: Text(
                              typeItem.sovmBySurfaceFormatted,
                              style: const TextStyle(
                                color: Color(0xFF48484A),
                                fontSize: 10,
                                fontFamily: 'Fustat',
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
