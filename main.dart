import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapsTest extends StatefulWidget {
  const MapsTest({super.key});

  @override
  State<MapsTest> createState() => _MapsTestState();
}

class _MapsTestState extends State<MapsTest> {
  List<Marker> _marker = [];

  late GoogleMapController mapController;

  // Lokasi awal Telkom University Bandung
  final LatLng _center = const LatLng(-6.973007, 107.630154);

  // Lokasi wisata baru : Gedung Sate Bandung
  final LatLng _wisata = const LatLng(-6.902481, 107.618782);

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;

    setState(() {
      _marker.add(
        Marker(
          markerId: const MarkerId("Telkom University"),
          position: _center,
          infoWindow: const InfoWindow(
            title: "Telkom University",
            snippet: "Bandung",
          ),
        ),
      );
    });
  }

  void _pindahLokasi() {
    mapController.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: _wisata,
          zoom: 15,
        ),
      ),
    );

    setState(() {
      _marker.add(
        Marker(
          markerId: const MarkerId("Gedung Sate"),
          position: _wisata,
          infoWindow: const InfoWindow(
            title: "Gedung Sate",
            snippet: "Tempat Wisata Bandung",
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Maps Telkom University"),
      ),
      body: SafeArea(
        child: GoogleMap(
          onMapCreated: _onMapCreated,
          initialCameraPosition: CameraPosition(
            target: _center,
            zoom: 14,
          ),
          markers: Set<Marker>.of(_marker),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _pindahLokasi,
        child: const Icon(Icons.location_on),
      ),
    );
  }
}