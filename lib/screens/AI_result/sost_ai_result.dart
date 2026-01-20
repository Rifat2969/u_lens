import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/visit_call_models/product_category_model.dart';
import 'package:ubl/theme/colors.dart';

import '../../models/ai_result_model/sost_ai_result_model.dart';

class SostAiResult extends StatefulWidget {
  const SostAiResult({super.key});

  @override
  State<SostAiResult> createState() => _SostAiResultState();
}

class _SostAiResultState extends State<SostAiResult> {
  late final List<ProductCategoryModel> _productCategories;
  late final List<SostAiResultModel> _sostData;

  @override
  void initState() {
    super.initState();
    _productCategories = ProductCategoryModel.dummyList();
    _sostData = SostAiResultModel.dummyList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), color: DynamicColors.backgroundColor),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Static texts at top
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Combined Sachet Hanger: ${_sostData.first.combinedSachetHanger}",
                    style: TextStyle(
                      color: const Color(0xFF464892),
                      fontSize: 10,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "Brand Exclusive Hanger: ${_sostData.first.brandExclusiveHanger}",
                    style: TextStyle(
                      color: const Color(0xFF464892),
                      fontSize: 10,
                      fontFamily: 'Fustat',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.height),
                ],
              ),

              // Single table with multi-line text support
              Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    // Table Header
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Sachet Name',
                              style: TextStyle(
                                color: const Color(0xFF48484A),
                                fontSize: 10,
                                fontFamily: 'Fustat',
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.visible,
                              softWrap: true,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Company',
                              style: TextStyle(
                                color: const Color(0xFF48484A),
                                fontSize: 10,
                                fontFamily: 'Fustat',
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.visible,
                              softWrap: true,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Visible Qty',
                              style: TextStyle(
                                color: const Color(0xFF48484A),
                                fontSize: 10,
                                fontFamily: 'Fustat',
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.visible,
                              softWrap: true,
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              'Orientation\nAdherence',
                              style: TextStyle(
                                color: const Color(0xFF48484A),
                                fontSize: 10,
                                fontFamily: 'Fustat',
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.visible,
                              softWrap: true,
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              'Slot\nAdherence',
                              style: TextStyle(
                                color: const Color(0xFF48484A),
                                fontSize: 10,
                                fontFamily: 'Fustat',
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.visible,
                              softWrap: true,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Divider line
                    const Divider(color: Color(0xFFB4CCF4), height: 1),

                    // Table Rows with multi-line support
                    ..._sostData.map((item) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: _sostData.indexOf(item) < _sostData.length - 1
                                ? const BorderSide(color: Color(0xFFB4CCF4), width: 1)
                                : BorderSide.none,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Sachet Name
                            Expanded(
                              flex: 2,
                              child: Container(
                                padding: const EdgeInsets.only(right: 4),
                                child: Text(
                                  item.sachetName,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontFamily: 'Fustat',
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF48484A),
                                  ),
                                  maxLines: 3,
                                  overflow: TextOverflow.visible,
                                  softWrap: true,
                                ),
                              ),
                            ),
                            // Company
                            Expanded(
                              flex: 2,
                              child: Container(
                                padding: const EdgeInsets.only(right: 4),
                                child: Text(
                                  item.company,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontFamily: 'Fustat',
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF48484A),
                                  ),
                                  maxLines: 3,
                                  overflow: TextOverflow.visible,
                                  softWrap: true,
                                ),
                              ),
                            ),
                            // Visible Qty
                            Expanded(
                              flex: 2,
                              child: Container(
                                alignment: Alignment.center,
                                child: Text(
                                  item.visibleQty.toString(),
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontFamily: 'Fustat',
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF48484A),
                                  ),
                                  maxLines: 3,
                                  overflow: TextOverflow.visible,
                                  softWrap: true,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            // Orientation Adherence
                            Expanded(
                              flex: 2,
                              child: Container(
                                alignment: Alignment.center,
                                child: Text(
                                  item.orientationAdherence ? "Yes" : "No",
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontFamily: 'Fustat',
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF48484A),
                                  ),
                                  maxLines: 3,
                                  overflow: TextOverflow.visible,
                                  softWrap: true,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            // Slot Adherence
                            Expanded(
                              flex: 1,
                              child: Container(
                                alignment: Alignment.center,
                                child: Text(
                                  item.slotAdherence,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontFamily: 'Fustat',
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF48484A),
                                  ),
                                  maxLines: 3,
                                  overflow: TextOverflow.visible,
                                  softWrap: true,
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

              // --- INSERTED OVERALL RESULT TABLE HERE ---
              const SizedBox(height: 16),
              // Overall Result Table
              Container(
                decoration: BoxDecoration(color: Color(0xFFB4CCF4), borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    // Header
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Text(
                              'Category Name',
                              style: TextStyle(
                                color: const Color(0xFF48484A),
                                fontSize: 10,
                                fontFamily: 'Fustat',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              'UBL',
                              style: TextStyle(
                                color: const Color(0xFF48484A),
                                fontSize: 10,
                                fontFamily: 'Fustat',
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              'Competitor',
                              style: TextStyle(
                                color: const Color(0xFF48484A),
                                fontSize: 10,
                                fontFamily: 'Fustat',
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(color: Colors.white),

                    // Rows
                    ..._productCategories.map((category) {
                      final ublVisible = _sostData.fold<int>(
                        0,
                        (sum, item) => sum + (item.company.toLowerCase().contains('unilever') ? item.visibleQty : 0),
                      );
                      final totalVisible = _sostData.fold<int>(0, (sum, item) => sum + item.visibleQty);

                      final ublPercentage = totalVisible > 0 ? ((ublVisible / totalVisible) * 100).round() : 0;
                      final competitorPercentage = 100 - ublPercentage;

                      return Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    category.name,
                                    style: const TextStyle(fontSize: 10),
                                    maxLines: 2,
                                    softWrap: true,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    '$ublPercentage%',
                                    style: const TextStyle(fontSize: 10),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text(
                                    '$competitorPercentage%',
                                    style: const TextStyle(fontSize: 10),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Add white divider between rows
                          const Divider(color: Colors.white, height: 1, thickness: 1),
                        ],
                      );
                    }),
                  ],
                ),
              ),
              // --- END OVERALL RESULT TABLE ---
            ],
          ),
        ),
      ],
    );
  }
}
