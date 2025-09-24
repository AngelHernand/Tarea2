// Modelo para las civilizaciones
class Civilization {
  final String id;
  final String name;
  final String period;
  final String description;
  final String imagePath;
  final List<String> achievements;
  final String regionId;

  const Civilization({
    required this.id,
    required this.name,
    required this.period,
    required this.description,
    required this.imagePath,
    required this.achievements,
    required this.regionId,
  });
}

// Modelo para sitios arqueológicos
class ArchaeologicalSite {
  final String id;
  final String name;
  final String civilization;
  final String period;
  final String description;
  final String imagePath;
  final List<String> artifacts;
  final String location;

  const ArchaeologicalSite({
    required this.id,
    required this.name,
    required this.civilization,
    required this.period,
    required this.description,
    required this.imagePath,
    required this.artifacts,
    required this.location,
  });
}