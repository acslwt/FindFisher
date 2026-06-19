class Spot {
  final String id;
  final String name;
  final double lat;
  final double lng;
  final bool isActive;
  final List<String> species;

  const Spot({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.isActive,
    required this.species,
  });
}
