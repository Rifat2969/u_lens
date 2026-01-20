import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as google_maps;
import 'package:http/http.dart' as http;
import 'package:ubl/models/control_call_models/store_status_model.dart';
import 'package:ubl/theme/colors.dart';
import 'package:ubl/theme/custom_appBar.dart';
import 'package:url_launcher/url_launcher.dart';

class StoreLocationScreen extends StatefulWidget {
  final StoreStatusModel store;

  const StoreLocationScreen({super.key, required this.store});

  @override
  State<StoreLocationScreen> createState() => _StoreLocationScreenState();
}

class _StoreLocationScreenState extends State<StoreLocationScreen> {
  google_maps.LatLng? _currentLocation;
  Set<google_maps.Marker> _markers = {};
  Set<google_maps.Polyline> _polylines = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _createMarkers();
          setState(() => _isLoading = false);
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _createMarkers();
        setState(() => _isLoading = false);
        return;
      }

      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);

      setState(() {
        _currentLocation = google_maps.LatLng(position.latitude, position.longitude);
        _createMarkers();
        _isLoading = false;
      });
    } catch (e) {
      _createMarkers();
      setState(() => _isLoading = false);
    }
  }

  void _createMarkers() {
    final storeLocation = google_maps.LatLng(widget.store.latitude ?? 23.8103, widget.store.longitude ?? 90.4125);

    final markers = {
      google_maps.Marker(
        markerId: google_maps.MarkerId('store'),
        position: storeLocation,
        icon: google_maps.BitmapDescriptor.defaultMarkerWithHue(google_maps.BitmapDescriptor.hueBlue),
        infoWindow: google_maps.InfoWindow(title: widget.store.storeName, snippet: widget.store.address),
      ),
    };

    if (_currentLocation != null) {
      markers.add(
        google_maps.Marker(
          markerId: google_maps.MarkerId('current_location'),
          position: _currentLocation!,
          icon: google_maps.BitmapDescriptor.defaultMarkerWithHue(google_maps.BitmapDescriptor.hueGreen),
          infoWindow: google_maps.InfoWindow(title: 'Your Location'),
        ),
      );
    }

    setState(() {
      _markers = markers;
    });
  }

  Future<List<google_maps.LatLng>> _fetchRoute(google_maps.LatLng origin, google_maps.LatLng destination) async {
    final apiKey = 'AIzaSyCx-oG29eqXb1ILr1Zrt9HptZ9gty0tImU';
    final url =
        'https://maps.googleapis.com/maps/api/directions/json?origin=${origin.latitude},${origin.longitude}&destination=${destination.latitude},${destination.longitude}&mode=driving&key=$apiKey';

    final response = await http.get(Uri.parse(url));
    final data = jsonDecode(response.body);

    if ((data['routes'] as List).isEmpty) {
      return [];
    }

    final points = data['routes'][0]['overview_polyline']['points'];
    return _decodePolyline(points);
  }

  List<google_maps.LatLng> _decodePolyline(String encoded) {
    List<google_maps.LatLng> polyline = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      polyline.add(google_maps.LatLng(lat / 1e5, lng / 1e5));
    }
    return polyline;
  }

  void _getDirections() async {
    final storeLocation = google_maps.LatLng(widget.store.latitude ?? 23.8103, widget.store.longitude ?? 90.4125);

    final origin = _currentLocation!;
    final destination = storeLocation;

    final routePoints = await _fetchRoute(origin, destination);

    if (routePoints.isEmpty) {
      final url = Uri.parse(
        'https://www.google.com/maps/dir/?api=1&origin=${origin.latitude},${origin.longitude}&destination=${destination.latitude},${destination.longitude}&travelmode=driving',
      );
      await launchUrl(url, mode: LaunchMode.externalApplication);
      return;
    }

    setState(() {
      _polylines = {
        google_maps.Polyline(
          polylineId: google_maps.PolylineId('route'),
          color: Colors.blue,
          width: 5,
          points: routePoints,
        ),
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Store Location'),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                google_maps.GoogleMap(
                  initialCameraPosition: google_maps.CameraPosition(
                    target: google_maps.LatLng(widget.store.latitude ?? 23.8103, widget.store.longitude ?? 90.4125),
                    zoom: 14.0,
                  ),
                  markers: _markers,
                  polylines: _polylines,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: ElevatedButton(
                    onPressed: _getDirections,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: DynamicColors.primaryColor,
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text('Show Directions', style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),
              ],
            ),
    );
  }
}
