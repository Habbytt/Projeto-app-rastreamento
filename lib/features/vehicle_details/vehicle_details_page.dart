import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../models/vehicle_model.dart';

class VehicleDetailsPage extends StatelessWidget {
  final VehicleModel vehicle;

  const VehicleDetailsPage({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(vehicle.name)),
      body: Column(
        children: [
          // 🗺️ MAPA
          SizedBox(
            height: 300,
            child: FlutterMap(
              options: MapOptions(
                initialCenter: LatLng(vehicle.lat, vehicle.lng),
                initialZoom: 15,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.rastreamento',
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: LatLng(vehicle.lat, vehicle.lng),
                      width: 40,
                      height: 40,
                      child: const Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 40,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 📋 DADOS
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Placa: ${vehicle.plate}',
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 8),
                Text('Localização: ${vehicle.location}'),
                const SizedBox(height: 8),
                Text('Velocidade: ${vehicle.speed} km/h'),
                const SizedBox(height: 8),
                Text('Ignição: ${vehicle.ignitionOn ? "Ligada" : "Desligada"}'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
