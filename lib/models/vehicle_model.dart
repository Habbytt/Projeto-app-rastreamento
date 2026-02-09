class VehicleModel {
  final String plate;
  final String name;
  final bool isMoving;
  final bool ignitionOn;
  final String location;
  final double speed;
  final double lat;
  final double lng;

  VehicleModel({
    required this.plate,
    required this.name,
    required this.isMoving,
    required this.ignitionOn,
    required this.location,
    required this.speed,
    required this.lat,
    required this.lng,
  });
}
