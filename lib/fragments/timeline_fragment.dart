import 'package:flutter/material.dart';
import '../models/cultural_region.dart';

class TimelineFragment extends StatefulWidget {
  final CulturalRegion region;
  final Function(String) onCivilizationSelected;
  final String? selectedCivilization;

  const TimelineFragment({
    super.key,
    required this.region,
    required this.onCivilizationSelected,
    this.selectedCivilization,
  });

  @override
  State<TimelineFragment> createState() => _TimelineFragmentState();
}

class _TimelineFragmentState extends State<TimelineFragment>
    with SingleTickerProviderStateMixin {
  
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;
  
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutBack,
    ));
    
    _slideController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: Column(
        children: [
          const SizedBox(height: 80), // Espacio para el título
          
          // Timeline horizontal
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: widget.region.civilizations
                    .asMap()
                    .entries
                    .map((entry) => _buildCivilizationCard(
                          entry.value,
                          entry.key,
                        ))
                    .toList(),
              ),
            ),
          ),
          
          // Información contextual
          Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.indigo.withOpacity(0.8),
                  Colors.purple.withOpacity(0.6),
                ],
              ),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: Colors.amber.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '📍 Información de la Región',
                  style: TextStyle(
                    color: Colors.amber,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.region.description,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Toca una civilización para explorar sus sitios arqueológicos',
                  style: TextStyle(
                    color: Colors.amber,
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCivilizationCard(String civilization, int index) {
    final isSelected = widget.selectedCivilization == civilization;
    final periods = _getCivilizationPeriods();
    final period = periods[civilization] ?? 'Período Clásico';
    
    return Container(
      width: 280,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      child: GestureDetector(
        onTap: () => widget.onCivilizationSelected(civilization),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          transform: Matrix4.identity()
            ..scale(isSelected ? 1.05 : 1.0),
          child: Card(
            elevation: isSelected ? 12 : 6,
            color: isSelected 
                ? Colors.amber.withOpacity(0.2) 
                : const Color(0xFF2a2a4a),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: isSelected ? Colors.amber : Colors.transparent,
                width: 2,
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Línea temporal visual
                  Container(
                    height: 60,
                    child: Row(
                      children: [
                        // Punto en la línea temporal
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSelected ? Colors.amber : Colors.blue,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                        // Línea temporal
                        Expanded(
                          child: Container(
                            height: 4,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  isSelected ? Colors.amber : Colors.blue,
                                  Colors.transparent,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Nombre de la civilización
                  Text(
                    civilization,
                    style: TextStyle(
                      color: isSelected ? Colors.amber : Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Período
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      period,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Descripción breve
                  Text(
                    _getCivilizationDescription(civilization),
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      height: 1.4,
                    ),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Botón para explorar
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => widget.onCivilizationSelected(civilization),
                      icon: const Icon(Icons.explore, size: 16),
                      label: const Text('Explorar Sitios'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isSelected 
                            ? Colors.amber 
                            : Colors.blue.withOpacity(0.8),
                        foregroundColor: isSelected ? Colors.black : Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Map<String, String> _getCivilizationPeriods() {
    return {
      'Teotihuacanos': '200 a.C. - 650 d.C.',
      'Aztecas': '1345 - 1521 d.C.',
      'Olmecas': '1500 - 400 a.C.',
      'Mayas': '2000 a.C. - 1500 d.C.',
      'Zapotecas': '700 a.C. - 1500 d.C.',
      'Tarascos': '1000 - 1530 d.C.',
      'Cultura de Chupícuaro': '500 a.C. - 300 d.C.',
      'Cultura de Capacha': '1500 - 1000 a.C.',
      'Cultura Paquimé': '700 - 1450 d.C.',
      'Cultura Casas Grandes': '1130 - 1300 d.C.',
      'Hohokam': '300 - 1450 d.C.',
    };
  }

  String _getCivilizationDescription(String civilization) {
    const descriptions = {
      'Teotihuacanos': 'Constructores de la gran metrópoli de Teotihuacán, conocidos por sus monumentales pirámides y avanzada planificación urbana.',
      'Aztecas': 'Poderoso imperio que dominó el centro de México, famosos por su capital Tenochtitlan y su rica cultura guerrera.',
      'Olmecas': 'Considerados la "cultura madre" de Mesoamérica, famosos por sus colosales cabezas de piedra y su influencia cultural.',
      'Mayas': 'Brillante civilización conocida por sus avances en astronomía, matemáticas, escritura jeroglífica y arquitectura monumental.',
      'Zapotecas': 'Habitantes de Oaxaca, constructores de Monte Albán y pioneros en el desarrollo urbano y la escritura en Mesoamérica.',
      'Tarascos': 'Pueblo del occidente mexicano, hábiles metalurgistas y únicos en resistir la expansión azteca.',
      'Cultura de Chupícuaro': 'Antigua cultura del Bajío conocida por su cerámica policromada y figurillas distintivas.',
      'Cultura de Capacha': 'Una de las culturas más antiguas del occidente, conocida por su cerámica y organización social temprana.',
      'Cultura Paquimé': 'Civilización del norte de México, famosa por sus construcciones de adobe y redes comerciales.',
      'Cultura Casas Grandes': 'Cultura del norte caracterizada por sus grandes complejos habitacionales y artesanías.',
      'Hohokam': 'Pueblo del desierto conocido por sus sofisticados sistemas de irrigación y cerámica roja.',
    };
    
    return descriptions[civilization] ?? 'Importante civilización prehispánica de México.';
  }
}