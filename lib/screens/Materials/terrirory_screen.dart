// ignore_for_file: must_be_immutable, prefer_typing_uninitialized_variables, strict_top_level_inference

import 'package:flutter/material.dart';
import 'package:ubl/auth/auth_service.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/materials_page_models/territory_location_model.dart';
import 'package:ubl/screens/Materials/materials_distribution_screen.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../theme/custom_radio.dart';

class TerritoryScreen extends StatefulWidget {
  var title;

  TerritoryScreen({super.key, required this.title});

  @override
  State<TerritoryScreen> createState() => _TerritoryScreenState();
}

class _TerritoryScreenState extends State<TerritoryScreen> {
  String? _selectPeople;
  final List<String> _reasons = ["CMs", "WMAs", "CCs"];

  @override
  Widget build(BuildContext context) {
    final isFS = AuthService.isFS;
    late final userTerritoryLocation = isFS ? FSTerritoryLocations : CMTerritoryLocations;
    return Scaffold(
      backgroundColor: DynamicColors.backgroundColor,
      appBar: CustomAppBar(title: '${widget.title} Materials'),
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Select Territory', style: AppTextStyles.appbarText.copyWith(color: DynamicColors.primaryColor)),
            SizedBox(height: 2.height),
            Flexible(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: userTerritoryLocation.length,
                itemBuilder: (context, index) {
                  var territoryLocation = userTerritoryLocation[index];
                  return InkWell(
                    onTap: () {
                      if (_selectPeople == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Please select CMs, WMAs or CCs first'),
                            backgroundColor: Colors.black,
                          ),
                        );
                        return;
                      }

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MaterialsDistributionScreen(
                            title: territoryLocation.location,
                            territoryType: _selectPeople!,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsetsGeometry.symmetric(vertical: 8),
                      padding: EdgeInsets.all(10),
                      width: 100.width,
                      height: 7.height,
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Row(
                        children: [
                          Text(territoryLocation.location, style: AppTextStyles.title),
                          Spacer(),
                          Text('${territoryLocation.outletCount} outlets', style: AppTextStyles.title),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_ios, color: DynamicColors.primaryColor, size: 22),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Text('Distribute to', style: AppTextStyles.bodyTitleText),
            SizedBox(height: 2.height),
            ..._reasons.map((people) {
              final isSelected = _selectPeople == people;
              return CustomRadio(
                selected: isSelected,
                label: people,
                labelStyle: AppTextStyles.secondaryText,
                onTap: () {
                  setState(() {
                    _selectPeople = people;
                  });
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
