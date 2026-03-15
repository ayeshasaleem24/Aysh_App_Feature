import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GoogleMapScreen extends StatefulWidget {
  const GoogleMapScreen({Key? key}) : super(key: key);

  @override
  State<GoogleMapScreen> createState() => _GoogleMapScreenState();
}

class _GoogleMapScreenState extends State<GoogleMapScreen> {
  late GoogleMapController mapController;

  final LatLng location = const LatLng(24.8607, 67.0011);

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  final Set<Marker> markers = {
    const Marker(
      markerId: MarkerId("karachi"),
      position: LatLng(24.8607, 67.0011),
      infoWindow: InfoWindow(title: "Karachi"),
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Google Map")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(target: location, zoom: 14),
        onMapCreated: _onMapCreated,
        markers: markers,
        mapType: MapType.normal,
        myLocationEnabled: false,
        zoomControlsEnabled: true,
      ),
    );
  }
}
