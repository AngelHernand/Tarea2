import 'package:flutter/material.dart';
import '../models/cultural_region.dart';

class MapFragment extends StatefulWidget {
  final Function(CulturalRegion) onRegionSelected;
  final CulturalRegion? selectedRegion;

  const MapFragment({
    super.key,
    required this.onRegionSelected,
    this.selectedRegion,
  });

  @override
  State<MapFragment> createState() => _MapFragmentState();
}

class _MapFragmentState extends State<MapFragment>
    with SingleTickerProviderStateMixin {
  
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
    
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        height: MediaQuery.of(context).size.height * 0.7,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Título en la parte superior
            Positioned(
              top: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  '🗺️ Regiones Culturales de México',
                  style: TextStyle(
                    color: Colors.amber,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            
            // Contenedor del mapa con posicionamiento relativo
            Positioned(
              top: 80,
              child: Container(
                width: MediaQuery.of(context).size.width * 0.8,
                height: MediaQuery.of(context).size.height * 0.45,
                child: Stack(
                  children: [
                    // Mapa base de México
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        'assets/images/MapChart_Map.png',
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: double.infinity,
                            height: double.infinity,
                            color: const Color(0xFF2a2a4a),
                            child: const Icon(
                              Icons.map,
                              size: 100,
                              color: Colors.amber,
                            ),
                          );
                        },
                      ),
                    ),
                    
                    // Botones de regiones posicionados relativamente al mapa
                    ...RegionData.regions.map((region) => _buildRegionButton(region)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRegionButton(CulturalRegion region) {
    final positions = _getRegionPositions();
    final position = positions[region.id];
    
    if (position == null) return const SizedBox.shrink();
    
    final isSelected = widget.selectedRegion?.id == region.id;
    
    return Positioned(
      // Usar fracciones del contenedor del mapa en lugar de la pantalla completa
      left: position['left']! * (MediaQuery.of(context).size.width * 0.8) - 22.5, // Centrar el botón
      top: position['top']! * (MediaQuery.of(context).size.height * 0.45) - 22.5,  // Centrar el botón
      child: AnimatedBuilder(
        animation: _pulseAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: isSelected ? _pulseAnimation.value : 1.0,
            child: GestureDetector(
              onTap: () => widget.onRegionSelected(region),
              child: Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? Colors.amber : Colors.red.withOpacity(0.9),
                  boxShadow: [
                    BoxShadow(
                      color: (isSelected ? Colors.amber : Colors.red)
                          .withOpacity(0.6),
                      blurRadius: 12,
                      spreadRadius: 1,
                    ),
                  ],
                  border: Border.all(
                    color: Colors.white,
                    width: 3,
                  ),
                ),
                child: const Icon(
                  Icons.location_on,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Map<String, Map<String, double>> _getRegionPositions() {
    // Coordenadas ajustadas según la posición real en el mapa
    return {
      'centro': {'left': 0.58, 'top': 0.58},     // Centro (Ciudad de México, Estado de México)
      'sureste': {'left': 0.82, 'top': 0.68},   // Sureste - más arriba (Yucatán, Chiapas, Tabasco)
      'occidente': {'left': 0.25, 'top': 0.45}, // Occidente - más arriba (Jalisco, Nayarit, Colima)
      'norte': {'left': 0.48, 'top': 0.35},     // Norte - más abajo (Chihuahua, Coahuila, Nuevo León)
    };
  }
}