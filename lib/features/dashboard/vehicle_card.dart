import 'package:flutter/material.dart';
import '../../models/vehicle_model.dart';
import '../vehicle_details/vehicle_details_page.dart';

class VehicleCard extends StatelessWidget {
  final VehicleModel vehicle;

  const VehicleCard({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        title: Text('${vehicle.name} (${vehicle.plate})'),
        subtitle: Text(vehicle.location),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              vehicle.isMoving ? Icons.directions_car : Icons.local_parking,
              color: vehicle.isMoving ? Colors.green : Colors.red,
            ),
            Text('${vehicle.speed} km/h'),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VehicleDetailsPage(vehicle: vehicle),
            ),
          );
        },
      ),
    );
  }
}
