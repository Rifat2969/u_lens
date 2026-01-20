import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/theme/custom_buttons.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../models/materials_page_models/confirm_materials_model.dart';
import 'materials_review.dart';

class ConfirmMaterialsScreen extends StatefulWidget {
  const ConfirmMaterialsScreen({super.key});

  @override
  State<ConfirmMaterialsScreen> createState() => _ConfirmMaterialsScreenState();
}

class _ConfirmMaterialsScreenState extends State<ConfirmMaterialsScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text('Assigned Town', style: AppTextStyles.bodyText.copyWith(color: const Color(0xFF626265))),
          const SizedBox(height: 10),

          // Town list
          Expanded(
            child: ListView.builder(
              itemCount: confirmMaterialsData.length,
              itemBuilder: (context, townIndex) {
                final town = confirmMaterialsData[townIndex];

                // Group items by category
                final Map<String, List<CategoryItem>> groupedItems = {};
                for (final item in town.items) {
                  groupedItems.putIfAbsent(item.category, () => []);
                  groupedItems[item.category]!.add(item);
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Town Name
                    Text(
                      town.townName,
                      style: const TextStyle(
                        color: Color(0xFF1C1C1E),
                        fontSize: 20,
                        fontFamily: 'Archivo',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Category-wise tables
                    Column(
                      children: groupedItems.entries.map((entry) {
                        final categoryName = entry.key;
                        final items = entry.value;

                        return Column(
                          children: [
                            // Table Header (Category-wise)
                            Row(
                              children: [
                                Expanded(
                                  flex: 4,
                                  child: Text(
                                    '$categoryName Category',
                                    style: const TextStyle(
                                      color: Color(0xFF1C1C1E),
                                      fontSize: 16,
                                      fontFamily: 'Archivo',
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                if (groupedItems.keys.toList().indexOf(categoryName) == 0) ...[
                                  const Expanded(
                                    flex: 2,
                                    child: Text(
                                      'Allocated',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Color(0xFF1C1C1E),
                                        fontSize: 16,
                                        fontFamily: 'Archivo',
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const Expanded(
                                    flex: 2,
                                    child: Text(
                                      'Balance',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Color(0xFF1C1C1E),
                                        fontSize: 16,
                                        fontFamily: 'Archivo',
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ] else ...[
                                  const Spacer(flex: 4),
                                ],
                              ],
                            ),
                            SizedBox(height: 1.height),

                            // Table Rows
                            ...items.map((item) {
                              return Column(
                                children: [
                                  Row(
                                    children: [
                                      Image.asset('assets/images/camera.png'),
                                      SizedBox(width: 2.width),
                                      Expanded(
                                        flex: 3,
                                        child: Text(
                                          item.name,
                                          style: const TextStyle(
                                            color: Color(0xFF1C1C1E),
                                            fontSize: 14,
                                            fontFamily: 'Archivo',
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Text(
                                          item.allocated.toString(),
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            color: Color(0xFF1C1C1E),
                                            fontSize: 14,
                                            fontFamily: 'Archivo',
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 2,
                                        child: Text(
                                          item.balance.toString(),
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            color: Color(0xFF1C1C1E),
                                            fontSize: 14,
                                            fontFamily: 'Archivo',
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: .5.height),
                                ],
                              );
                            }),
                          ],
                        );
                      }).toList(),
                    ),

                    // Spacing between towns
                    if (townIndex < confirmMaterialsData.length - 1) const SizedBox(height: 32),
                  ],
                );
              },
            ),
          ),
          CustomButtonStyles.fullButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => MaterialsReview()));
            },
            text: 'Add to Inventory',
          ),
        ],
      ),
    );
  }
}
