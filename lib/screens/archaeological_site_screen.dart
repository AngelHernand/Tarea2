import 'package:flutter/material.dart';

class ArchaeologicalSiteScreen extends StatefulWidget {
  final String regionName;
  final String civilizationName;

  const ArchaeologicalSiteScreen({
    super.key,
    required this.regionName,
    required this.civilizationName,
  });

  @override
  State<ArchaeologicalSiteScreen> createState() => _ArchaeologicalSiteScreenState();
}

class _ArchaeologicalSiteScreenState extends State<ArchaeologicalSiteScreen>
    with TickerProviderStateMixin {
  
  late AnimationController _excavationController;
  late Animation<double> _layerAnimation;
  
  int selectedHotspot = -1;
  int selectedArtifactIndex = 0;

  @override
  void initState() {
    super.initState();
    _excavationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _layerAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _excavationController,
      curve: Curves.easeOutCubic,
    ));
    
    _excavationController.forward();
  }

  @override
  void dispose() {
    _excavationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1a0d00),
      appBar: AppBar(
        title: Text(
          '${widget.civilizationName} - Sitios Arqueológicos',
          style: const TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        backgroundColor: const Color(0xFF2d1810),
        foregroundColor: Colors.amber,
        elevation: 0,
      ),
      body: AnimatedBuilder(
        animation: _layerAnimation,
        builder: (context, child) {
          return Stack(
            children: [
              // Fondo de excavación arqueológica
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFF2d1810),
                      const Color(0xFF4a2c17),
                      const Color(0xFF6b3e07),
                    ],
                  ),
                ),
              ),
              
              // Capas de excavación que se revelan
              ...List.generate(3, (index) => _buildExcavationLayer(index)),
              
              // Vista principal del sitio
              Positioned.fill(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      
                      // Vista 360° simulada del sitio
                      _buildSiteView(),
                      
                      const SizedBox(height: 20),
                      
                      // Galería de artefactos
                      _buildArtifactGallery(),
                      
                      const SizedBox(height: 20),
                      
                      // Panel de información histórica
                      _buildHistoryPanel(),
                      
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildExcavationLayer(int layerIndex) {
    final delay = layerIndex * 0.3;
    final layerProgress = (_layerAnimation.value - delay).clamp(0.0, 1.0);
    
    return Positioned.fill(
      child: Opacity(
        opacity: 1.0 - layerProgress,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.brown.withOpacity(0.8),
                Colors.brown.withOpacity(0.4),
              ],
            ),
          ),
          child: CustomPaint(
            painter: ArchaeologicalLayerPainter(
              layerIndex,
              layerProgress,
            ),
            size: Size.infinite,
          ),
        ),
      ),
    );
  }

  Widget _buildSiteView() {
    final sites = _getSitesForCivilization(widget.civilizationName);
    
    return Container(
      height: 300,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Imagen del sitio (simulada)
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.orange.withOpacity(0.8),
                    Colors.brown.withOpacity(0.6),
                  ],
                ),
              ),
              child: Center(
                child: Icon(
                  _getIconForCivilization(widget.civilizationName),
                  size: 120,
                  color: Colors.white.withOpacity(0.7),
                ),
              ),
            ),
            
            // Hotspots interactivos
            ...sites.asMap().entries.map((entry) => 
              _buildHotspot(entry.key, entry.value, sites.length)
            ),
            
            // Título del sitio
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sites.isNotEmpty ? sites[0] : 'Sitio Principal',
                      style: const TextStyle(
                        color: Colors.amber,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Civilización: ${widget.civilizationName}',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHotspot(int index, String siteName, int total) {
    final positions = _getHotspotPositions(total);
    final position = positions[index % positions.length];
    final isSelected = selectedHotspot == index;
    
    return Positioned(
      left: position['x']! * 280,
      top: position['y']! * 250,
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedHotspot = isSelected ? -1 : index;
          });
          
          // Mostrar información del sitio
          _showSiteInfo(siteName);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: isSelected ? 50 : 40,
          height: isSelected ? 50 : 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isSelected ? Colors.amber : Colors.red.withOpacity(0.8),
            boxShadow: [
              BoxShadow(
                color: (isSelected ? Colors.amber : Colors.red)
                    .withOpacity(0.6),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Icon(
            Icons.location_on,
            color: Colors.white,
            size: isSelected ? 30 : 24,
          ),
        ),
      ),
    );
  }

  Widget _buildArtifactGallery() {
    final artifacts = _getArtifactsForCivilization(widget.civilizationName);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            '🏺 Galería de Artefactos',
            style: TextStyle(
              color: Colors.amber,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: artifacts.length,
            itemBuilder: (context, index) {
              final isSelected = selectedArtifactIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedArtifactIndex = index;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: isSelected ? 180 : 160,
                  margin: const EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: isSelected 
                        ? const Color(0xFF4a2c17)
                        : const Color(0xFF2d1810),
                    border: Border.all(
                      color: isSelected ? Colors.amber : Colors.transparent,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(15),
                            ),
                            gradient: LinearGradient(
                              colors: [
                                Colors.brown.withOpacity(0.6),
                                Colors.orange.withOpacity(0.4),
                              ],
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              _getArtifactIcon(index),
                              size: 60,
                              color: Colors.amber.withOpacity(0.8),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          artifacts[index],
                          style: TextStyle(
                            color: isSelected ? Colors.amber : Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryPanel() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF2d1810).withOpacity(0.9),
            const Color(0xFF4a2c17).withOpacity(0.7),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.amber.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '📜 Historia del Sitio',
            style: TextStyle(
              color: Colors.amber,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _getCivilizationHistory(widget.civilizationName),
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 15,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Icon(
                Icons.play_circle_filled,
                color: Colors.amber,
                size: 24,
              ),
              const SizedBox(width: 8),
              const Text(
                'Audio Guía Disponible',
                style: TextStyle(
                  color: Colors.amber,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showSiteInfo(String siteName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2d1810),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: Colors.amber.withOpacity(0.3),
            width: 1,
          ),
        ),
        title: Text(
          siteName,
          style: const TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Este es un importante sitio arqueológico de la civilización ${widget.civilizationName}. '
          'Aquí se han encontrado evidencias importantes de su cultura, arquitectura y forma de vida.',
          style: const TextStyle(
            color: Colors.white70,
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(
              'Cerrar',
              style: TextStyle(color: Colors.amber),
            ),
          ),
        ],
      ),
    );
  }

  List<String> _getSitesForCivilization(String civilization) {
    const sites = {
      'Teotihuacanos': ['Teotihuacán', 'Pirámide del Sol', 'Pirámide de la Luna'],
      'Aztecas': ['Templo Mayor', 'Tlatelolco', 'Tenochtitlan'],
      'Mayas': ['Chichen Itzá', 'Palenque', 'Uxmal'],
      'Tarascos': ['Tzintzuntzan', 'Ihuatzio', 'Tingambato'],
      'Zapotecas': ['Monte Albán', 'Mitla', 'Yagul'],
      'Olmecas': ['La Venta', 'Tres Zapotes', 'San Lorenzo'],
    };
    
    return sites[civilization] ?? ['Sitio Principal', 'Zona Ceremonial', 'Zona Residencial'];
  }

  List<String> _getArtifactsForCivilization(String civilization) {
    const artifacts = {
      'Teotihuacanos': ['Máscaras de Jade', 'Murales', 'Obsidiana Tallada', 'Cerámica Policromada'],
      'Aztecas': ['Piedra del Sol', 'Códices', 'Máscaras de Turquesa', 'Esculturas'],
      'Mayas': ['Estelas', 'Jade Tallado', 'Códices Mayas', 'Cerámica Polícroma'],
      'Tarascos': ['Objetos de Metal', 'Cerámica', 'Instrumentos Musicales', 'Herramientas'],
      'Zapotecas': ['Urnas Funerarias', 'Joyería de Oro', 'Códices', 'Esculturas'],
      'Olmecas': ['Cabezas Colosales', 'Figurillas de Jade', 'Hachas Ceremoniales', 'Máscaras'],
    };
    
    return artifacts[civilization] ?? ['Cerámica', 'Herramientas', 'Ornamentos', 'Esculturas'];
  }

  IconData _getIconForCivilization(String civilization) {
    const icons = {
      'Teotihuacanos': Icons.account_balance,
      'Aztecas': Icons.castle,
      'Mayas': Icons.temple_buddhist,
      'Tarascos': Icons.home_work,
      'Zapotecas': Icons.museum,
      'Olmecas': Icons.face,
    };
    
    return icons[civilization] ?? Icons.account_balance;
  }

  IconData _getArtifactIcon(int index) {
    const icons = [
      Icons.masks,
      Icons.palette,
      Icons.diamond,
      Icons.art_track,
      Icons.music_note,
      Icons.build,
    ];
    
    return icons[index % icons.length];
  }

  List<Map<String, double>> _getHotspotPositions(int total) {
    return [
      {'x': 0.2, 'y': 0.3},
      {'x': 0.7, 'y': 0.2},
      {'x': 0.5, 'y': 0.6},
      {'x': 0.8, 'y': 0.7},
      {'x': 0.3, 'y': 0.8},
    ].take(total).toList();
  }

  String _getCivilizationHistory(String civilization) {
    const histories = {
      'Teotihuacanos': 'Teotihuacán fue una de las ciudades más grandes del mundo antiguo, con una población de hasta 200,000 habitantes. Sus monumentales pirámides y complejos residenciales demuestran una sociedad altamente organizada y con conocimientos avanzados de ingeniería.',
      'Aztecas': 'El Imperio Azteca dominó gran parte de Mesoamérica desde su capital Tenochtitlan. Fueron grandes guerreros, comerciantes y constructores, creando un sistema político y religioso complejo que perduró hasta la llegada de los españoles.',
      'Mayas': 'La civilización maya se destacó por sus logros en astronomía, matemáticas y escritura. Construyeron ciudades monumentales en la selva y desarrollaron un calendario más preciso que el europeo de su época.',
      'Tarascos': 'Los tarascos o purépechas fueron hábiles metalurgistas y los únicos en resistir exitosamente la expansión azteca. Su capital Tzintzuntzan fue un importante centro ceremonial y político.',
      'Zapotecas': 'Los zapotecas fueron una de las primeras civilizaciones en desarrollar la escritura en América. Monte Albán fue su capital ceremonial, construida estratégicamente en la cima de una montaña.',
      'Olmecas': 'Considerados la cultura madre de Mesoamérica, los olmecas fueron pioneros en muchas tradiciones que influenciaron a civilizaciones posteriores. Sus colosales cabezas de piedra siguen siendo un misterio arqueológico.',
    };
    
    return histories[civilization] ?? 'Esta importante civilización prehispánica dejó un legado cultural significativo en la historia de México.';
  }
}

// Pintor personalizado para las capas de excavación
class ArchaeologicalLayerPainter extends CustomPainter {
  final int layerIndex;
  final double progress;
  
  ArchaeologicalLayerPainter(this.layerIndex, this.progress);
  
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color.lerp(
        Colors.brown.withOpacity(0.8),
        Colors.transparent,
        progress,
      )!
      ..style = PaintingStyle.fill;
    
    // Dibujar patrones de tierra y rocas
    for (int i = 0; i < 20; i++) {
      final random = (i + layerIndex * 100);
      final x = (random % size.width.toInt()).toDouble();
      final y = (random * 7 % size.height.toInt()).toDouble();
      
      canvas.drawCircle(
        Offset(x, y),
        3.0 + (random % 5),
        paint,
      );
    }
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}