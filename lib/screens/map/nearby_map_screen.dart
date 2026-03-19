import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../../providers/location_provider.dart';

class NearbyMapScreen extends StatefulWidget {
  @override
  _NearbyMapScreenState createState() => _NearbyMapScreenState();
}

class _NearbyMapScreenState extends State<NearbyMapScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => 
      Provider.of<LocationProvider>(context, listen: false).determinePosition()
    );
  }

  @override
  Widget build(BuildContext context) {
    final locProvider = Provider.of<LocationProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Nearby Providers')),
      body: locProvider.isLoading 
        ? Center(child: CircularProgressIndicator())
        : locProvider.currentLocation == null 
          ? Center(child: Text(locProvider.error ?? 'Enable GPS to view map.'))
          : FlutterMap(
              options: MapOptions(
                initialCenter: locProvider.currentLocation!,
                initialZoom: 13.0,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.localservices',
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: locProvider.currentLocation!,
                      width: 40,
                      height: 40,
                      child: Icon(Icons.my_location, color: Colors.blue, size: 40),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}
