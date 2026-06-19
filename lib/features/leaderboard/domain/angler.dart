class Angler {
  final int rank;
  final String name;
  final double bestCatch;
  final String species;
  final int trips;
  final String avatarInitials;
  final bool isCurrentUser;

  const Angler({
    required this.rank,
    required this.name,
    required this.bestCatch,
    required this.species,
    required this.trips,
    required this.avatarInitials,
    this.isCurrentUser = false,
  });
}
