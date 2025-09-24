// Modelo para las regiones culturales de México
class CulturalRegion {
  final String id;
  final String name;
  final String description;
  final List<String> civilizations;
  final String imagePath;
  final List<String> archaeologicalSites;

  const CulturalRegion({
    required this.id,
    required this.name,
    required this.description,
    required this.civilizations,
    required this.imagePath,
    required this.archaeologicalSites,
  });
}

// Datos de las regiones
class RegionData {
  static const List<CulturalRegion> regions = [
    CulturalRegion(
      id: 'centro',
      name: 'Centro',
      description: 'Cuna de grandes civilizaciones como Teotihuacán y los Aztecas',
      civilizations: ['Teotihuacanos', 'Aztecas', 'Olmecas'],
      imagePath: 'assets/images/region_centro.png',
      archaeologicalSites: ['Teotihuacán', 'Templo Mayor', 'Tlatelolco'],
    ),
    CulturalRegion(
      id: 'sureste',
      name: 'Sureste',
      description: 'Territorio de los Mayas y otras civilizaciones milenarias',
      civilizations: ['Mayas', 'Olmecas', 'Zapotecas'],
      imagePath: 'assets/images/region_sureste.png',
      archaeologicalSites: ['Chichen Itzá', 'Palenque', 'Uxmal', 'Monte Albán'],
    ),
    CulturalRegion(
      id: 'occidente',
      name: 'Occidente',
      description: 'Hogar de los Tarascos y culturas del occidente mexicano',
      civilizations: ['Tarascos', 'Cultura de Chupícuaro', 'Cultura de Capacha'],
      imagePath: 'assets/images/region_occidente.png',
      archaeologicalSites: ['Tzintzuntzan', 'Ihuatzio', 'La Quemada'],
    ),
    CulturalRegion(
      id: 'norte',
      name: 'Norte',
      description: 'Región de Paquimé y las culturas del norte árido',
      civilizations: ['Cultura Paquimé', 'Cultura Casas Grandes', 'Hohokam'],
      imagePath: 'assets/images/region_norte.png',
      archaeologicalSites: ['Paquimé', 'Casas Grandes', 'Cuarenta Casas'],
    ),
  ];
}