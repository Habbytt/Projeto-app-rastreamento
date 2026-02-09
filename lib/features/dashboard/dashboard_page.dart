import 'package:flutter/material.dart';
import '../../models/vehicle_model.dart';
import 'vehicle_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  List<VehicleModel> get vehicles => [
    VehicleModel(
      plate: 'ABC-1234',
      name: 'Caminhão Volvo',
      isMoving: true,
      ignitionOn: true,
      location: 'Icaraí - Niterói/RJ',
      speed: 72,
      lat: -22.9073,
      lng: -43.1026,
    ),

    VehicleModel(
      plate: 'XYZ-9876',
      name: 'Carro Fiat',
      isMoving: false,
      ignitionOn: false,
      location: 'Centro - SP',
      speed: 0,
      lat: -23.5505,
      lng: -46.6333,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Veículos Rastreados')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: vehicles.length,
        itemBuilder: (_, index) {
          return VehicleCard(vehicle: vehicles[index]);
        },
      ),
    );
  }
}
