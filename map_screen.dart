import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _controller;
  LatLng? _currentPosition;
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse && permission != LocationPermission.always) return;
    }

    final position = await Geolocator.getCurrentPosition();
    setState(() {
      _currentPosition = LatLng(position.latitude, position.longitude);
      _markers.add(Marker(
        markerId: const MarkerId('current'),
        position: _currentPosition!,
        infoWindow: const InfoWindow(title: 'Я здесь'),
      ));
    });

    _controller?.animateCamera(CameraUpdate.newLatLng(_currentPosition!));
  }

  void _drawRoute() {
    if (_currentPosition == null) return;
    // Имитация маршрута до условной точки
    const destination = LatLng(55.7558, 37.6176); // Москва, Кремль
    setState(() {
      _polylines.add(Polyline(
        polylineId: const PolylineId('route'),
        points: [_currentPosition!, destination],
        color: Colors.blue,
        width: 5,
      ));
    });
    _controller?.animateCamera(CameraUpdate.newLatLngZoom(destination, 10));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Карты и маршруты')),
      body: _currentPosition == null
          ? const Center(child: CircularProgressIndicator())
          : GoogleMap(
              initialCameraPosition: CameraPosition(
                target: _currentPosition!,
                zoom: 15,
              ),
              onMapCreated: (controller) => _controller = controller,
              markers: _markers,
              polylines: _polylines,
              myLocationEnabled: true,
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _drawRoute,
        child: const Icon(Icons.route),
      ),
    );
  }
}
