import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as google_maps;
import 'package:ubl/models/control_call_models/store_status_model.dart';
import 'package:ubl/screens/route/store_location_screen.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:ubl/theme/custom_padding.dart';

import '../../extention/number_exe.dart';
import '../../theme/text_styles.dart';

class StoreSelectionScreen extends StatefulWidget {
  const StoreSelectionScreen({super.key});

  @override
  State<StoreSelectionScreen> createState() => _StoreSelectionScreenState();
}

class _StoreSelectionScreenState extends State<StoreSelectionScreen> {
  Set<google_maps.Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _createMarkers();
  }

  void _createMarkers() {
    final markers = allStores.map((store) {
      final double lat = store.latitude ?? 23.8103;
      final double lng = store.longitude ?? 90.4125;

      return google_maps.Marker(
        markerId: google_maps.MarkerId(store.code),
        position: google_maps.LatLng(lat, lng),
        icon: google_maps.BitmapDescriptor.defaultMarkerWithHue(google_maps.BitmapDescriptor.hueBlue),
        infoWindow: google_maps.InfoWindow(
          title: store.storeName,
          snippet: '${store.address}\nStatus: ${store.status.toUpperCase()}',
        ),
      );
    }).toSet();

    setState(() {
      _markers = markers;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Bazar'),
      backgroundColor: DynamicColors.backgroundColor,
      body: Padding(
        padding: DynamicPadding.bodyPadding,
        child: Column(
          children: [
            SizedBox(
              height: 40.height,
              width: double.infinity,
              child: google_maps.GoogleMap(
                initialCameraPosition: google_maps.CameraPosition(
                  target: google_maps.LatLng(23.8103, 90.4125),
                  zoom: 12.0,
                ),
                markers: _markers,
              ),
            ),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: allStores.length,
                itemBuilder: (context, index) {
                  var storeStatus = allStores[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => StoreLocationScreen(store: storeStatus)),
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
                                  style: AppTextStyles.bodyText.copyWith(color: DynamicColors.primaryColor),
                                ),

                                Text('Outlet code: ${storeStatus.code}', style: AppTextStyles.secondaryText),
                                Text('Task Type: DA, POSM, QPDS, FAT, SOS', style: AppTextStyles.bodysubtitleText),
                                Text('Visit No.', style: AppTextStyles.bodysubtitleText),
                              ],
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios, color: DynamicColors.primaryColor, size: 20),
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
    );
  }
}
