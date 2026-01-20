import 'package:flutter/material.dart';
import 'package:ubl/extention/number_exe.dart';
import 'package:ubl/models/control_call_models/store_status_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';
import 'package:ubl/theme/text_styles.dart';

import '../../theme/custom_buttons.dart';
import 'fs_store_details.dart';

class FsOutletStatus extends StatefulWidget {
  final String? selectedStatus;
  final int selectedTabIndex;

  const FsOutletStatus({super.key, required this.selectedStatus, required this.selectedTabIndex});

  @override
  State<FsOutletStatus> createState() => _FsOutletStatusState();
}

class _FsOutletStatusState extends State<FsOutletStatus> {
  @override
  Widget build(BuildContext context) {
    final displayStores = widget.selectedStatus == null
        ? allStores
        : allStores.where((store) => store.status == widget.selectedStatus).toList();

    return Scaffold(
      appBar: CustomAppBar(title: 'Select Outlet'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: displayStores.isEmpty
            ? Center(child: Text('No outlets found', style: AppTextStyles.bodyText))
            : ListView.builder(
                itemCount: displayStores.length,
                itemBuilder: (context, index) {
                  var storeStatus = displayStores[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              FsStoreDetails(storeStatus: storeStatus, selectedTabIndex: widget.selectedTabIndex),
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      padding: EdgeInsets.all(16),
                      width: 100.width,
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  storeStatus.storeName,
                                  style: AppTextStyles.bodyTitleText.copyWith(color: DynamicColors.primaryColor),
                                ),
                                Text(
                                  storeStatus.address,
                                  style: TextStyle(
                                    color: const Color(0xFF48484A),
                                    fontSize: 14,
                                    fontFamily: 'Fustat',
                                    fontWeight: FontWeight.w400,
                                    height: 1.71,
                                    letterSpacing: 0.14,
                                  ),
                                ),
                                Text(
                                  'Outlet code: ${storeStatus.code}',
                                  style: TextStyle(
                                    color: const Color(0xFF48484A),
                                    fontSize: 14,
                                    fontFamily: 'Fustat',
                                    fontWeight: FontWeight.w400,
                                    height: 1.71,
                                    letterSpacing: 0.14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: ShapeDecoration(
                              color: storeStatus.status == 'passed' ? Color(0xFFACF7B6) : Color(0xFFF7ACAC),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: Text(
                              storeStatus.status,
                              style: AppTextStyles.bodysubtitleText.copyWith(
                                color: storeStatus.status == 'passed' ? Color(0xFF004700) : Color(0xFFDF1037),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Icon(Icons.arrow_forward_ios, color: DynamicColors.primaryColor, size: 20),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: MediaQuery.of(context).padding.bottom),
        child: CustomButtonStyles.fullButton(text: 'Next', onPressed: () {}),
      ),
    );
  }
}
