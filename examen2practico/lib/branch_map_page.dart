import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class BranchMapPage extends StatefulWidget {
  const BranchMapPage({super.key});

  @override
  State<BranchMapPage> createState() => _BranchMapPageState();
}

class _BranchMapPageState extends State<BranchMapPage> {
  // 1. posicion de la sucu
  static const LatLng _branchPosition = LatLng(18.9261, -99.2216);

  // 2. camara que se sentra en la surcusal
  static const CameraPosition _initialCamera = CameraPosition(
    target: _branchPosition,
    zoom: 16,
  );

  // 3. marcadores
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();

    // 4. arega un marcador cuando se inicia la pantalla
    _markers.add(
      const Marker(
        markerId: MarkerId('branch'),
        position: _branchPosition,
        infoWindow: InfoWindow(
          title: 'Sucursal Principal',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mapa de sucursal'),
      ),
      body: GoogleMap(
        initialCameraPosition: _initialCamera,
        markers: _markers,
        myLocationButtonEnabled: false,
        zoomControlsEnabled: true,
      ),
    );
  }
}
