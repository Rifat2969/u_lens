import 'package:flutter/material.dart';
import 'package:ubl/models/materials_page_models/materials_distribution_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_buttons.dart';
import 'package:ubl/theme/text_styles.dart';

import 'confirm_distribution_screen.dart';

class MaterialsDistributionScreen extends StatefulWidget {
  final String title;
  final String territoryType;

  const MaterialsDistributionScreen({super.key, required this.title, required this.territoryType});

  @override
  State<MaterialsDistributionScreen> createState() => _MaterialsDistributionScreenState();
}

class _MaterialsDistributionScreenState extends State<MaterialsDistributionScreen> {
  MaterialsDistributionModel _materialsData = MaterialsDistributionModel.dummy();
  bool _isLoading = false;

  List<bool> _isExpandedList = [];

  List<Map<String, int>> _materialCounts = [];

  @override
  void initState() {
    super.initState();
    _fetchMaterialsData();
  }

  Future<void> _fetchMaterialsData() async {
    setState(() {
      _isLoading = true;
    });

    setState(() {
      _materialsData = MaterialsDistributionModel.dummy();
      _isExpandedList = List.generate(_materialsData.distributionPoints.length, (index) => false);

      _materialCounts = _materialsData.distributionPoints.map((point) {
        return {
          "Shelf Talker": point.getCountByName("Shelf Talker"),
          "Display Stand": point.getCountByName("Display Stand"),
          "Banners": point.getCountByName("Banners"),
          "Posters": point.getCountByName("Posters"),
          "Cutout": point.getCountByName("Cutout"),
        };
      }).toList();

      _isLoading = false;
    });
  }

  void _toggleContainer(int index) {
    setState(() {
      _isExpandedList[index] = !_isExpandedList[index];
    });
  }

  void _incrementCount(int containerIndex, String materialName) {
    setState(() {
      _materialCounts[containerIndex][materialName] = (_materialCounts[containerIndex][materialName] ?? 0) + 1;
    });
  }

  void _decrementCount(int containerIndex, String materialName) {
    setState(() {
      final currentCount = _materialCounts[containerIndex][materialName] ?? 0;
      if (currentCount > 0) {
        _materialCounts[containerIndex][materialName] = currentCount - 1;
      }
    });
  }

  void _onContinuePressed() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConfirmDistributionScreen(
          distributionData: _materialsData,
          updatedCounts: _materialCounts,
          territoryName: widget.title,
          territoryType: widget.territoryType,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: widget.title),
      backgroundColor: DynamicColors.backgroundColor,
      body: _isLoading
          ? Center(child: CircularProgressIndicator(color: DynamicColors.primaryColor))
          : Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ..._materialsData.distributionPoints.asMap().entries.map(
                      (entry) => Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: _buildDistributionContainer(entry.value, entry.key),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(text: 'Continue', onPressed: _onContinuePressed),
      ),
    );
  }

  Widget _buildDistributionContainer(DistributionPoint distributionPoint, int index) {
    final isExpanded = _isExpandedList[index];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(distributionPoint.userName, style: AppTextStyles.title.copyWith(color: DynamicColors.primaryColor)),
              Row(
                children: [
                  Text("Apply All", style: AppTextStyles.title.copyWith(color: DynamicColors.primaryColor)),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => _toggleContainer(index),
                    child: Icon(isExpanded ? Icons.remove : Icons.add, color: const Color(0xFF453C95), size: 28),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),

          _hDivider(),

          AnimatedCrossFade(
            firstChild: Column(children: [_buildCollapsedRow(distributionPoint, index), _hDivider()]),
            secondChild: Column(
              children: [
                IntrinsicHeight(
                  child: Row(
                    children: [
                      _buildItemWithControls("Shelf Talker", index),
                      _vDivider(),
                      _buildItemWithControls("Display Stand", index),
                      _vDivider(),
                      _buildItemWithControls("Banners", index),
                    ],
                  ),
                ),
                _hDivider(),
                IntrinsicHeight(
                  child: Row(
                    children: [
                      _buildItemWithControls("Posters", index),
                      _vDivider(),
                      _buildItemWithControls("Cutout", index),
                    ],
                  ),
                ),
                _hDivider(),
              ],
            ),
            crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 300),
            firstCurve: Curves.easeInOut,
            secondCurve: Curves.easeInOut,
            sizeCurve: Curves.easeInOut,
          ),
        ],
      ),
    );
  }

  Widget _buildItemWithControls(String materialName, int containerIndex) {
    final currentCount = _materialCounts[containerIndex][materialName] ?? 0;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Column(
          children: [
            Text(
              materialName,
              style: AppTextStyles.bodysubtitleText.copyWith(color: Colors.black87),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Decrement button
                GestureDetector(
                  onTap: () => _decrementCount(containerIndex, materialName),
                  child: Icon(Icons.remove, size: 18, color: Colors.black54),
                ),
                const SizedBox(width: 12),
                // Count display
                Text(currentCount.toString().padLeft(2, '0'), style: AppTextStyles.secondaryText),
                const SizedBox(width: 12),
                // Increment button
                GestureDetector(
                  onTap: () => _incrementCount(containerIndex, materialName),
                  child: Icon(Icons.add, size: 18, color: Colors.black54),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCollapsedRow(DistributionPoint distributionPoint, int containerIndex) {
    return SizedBox(
      height: 60,
      child: Row(
        children: [
          _buildCollapsedItem("Shelf Talker", containerIndex),
          _vDivider(),
          _buildCollapsedItem("Display Stand", containerIndex),
          _vDivider(),
          _buildCollapsedItem("Banners", containerIndex),
          _vDivider(),
          _buildCollapsedItem("Posters", containerIndex),
          _vDivider(),
          _buildCollapsedItem("Cutout", containerIndex),
        ],
      ),
    );
  }

  Widget _buildCollapsedItem(String materialName, int containerIndex) {
    final currentCount = _materialCounts[containerIndex][materialName] ?? 0;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              currentCount.toString().padLeft(2, '0'),
              style: AppTextStyles.bodysubtitleText.copyWith(color: Colors.black87, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              materialName,
              style: AppTextStyles.bodysubtitleText.copyWith(color: Colors.black87, fontSize: 10),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _vDivider() {
    return Container(width: 1, color: Color(0xFFB4CCF4));
  }

  Widget _hDivider() {
    return Container(height: 1, width: double.infinity, color: Color(0xFFB4CCF4));
  }
}
