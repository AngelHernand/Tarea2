import 'package:flutter/material.dart';
import '../models/cultural_region.dart';
import '../models/civilization.dart';
import '../fragments/timeline_fragment.dart';
import 'archaeological_site_screen.dart';

class CivilizationScreen extends StatefulWidget {
  final CulturalRegion region;

  const CivilizationScreen({
    super.key,
    required this.region,
  });

  @override
  State<CivilizationScreen> createState() => _CivilizationScreenState();
}

class _CivilizationScreenState extends State<CivilizationScreen>
    with TickerProviderStateMixin {
  
  late AnimationController _portalController;
  late Animation<double> _portalAnimation;
  late Animation<double> _particleAnimation;
  
  String? selectedCivilization;

  @override
  void initState() {
    super.initState();
    _portalController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _portalAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _portalController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic),
    ));
    
    _particleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _portalController,
      curve: const Interval(0.3, 1.0, curve: Curves.easeInOut),
    ));
    
    _portalController.forward();
  }

  @override
  void dispose() {
    _portalController.dispose();
    super.dispose();
  }

  void _navigateToArchaeologicalSites(String civilizationName) {
    setState(() {
      selectedCivilization = civilizationName;
    });
    
    // Navegación simple con transición suave
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ArchaeologicalSiteScreen(
          regionName: widget.region.name,
          civilizationName: civilizationName,
        ),
      ),
    ).then((_) {
      setState(() {
        selectedCivilization = null;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0f0f23),
      appBar: AppBar(
        title: Text(
          'Región ${widget.region.name}',
          style: const TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF16213e),
        foregroundColor: Colors.amber,
        elevation: 0,
      ),
      body: AnimatedBuilder(
        animation: _portalAnimation,
        builder: (context, child) {
          return Stack(
            children: [
              // Fondo con efecto de portal temporal
              Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 1.5 * _portalAnimation.value,
                    colors: [
                      const Color(0xFF4a148c).withOpacity(0.8),
                      const Color(0xFF1a1a2e),
                      const Color(0xFF0f0f23),
                    ],
                  ),
                ),
              ),
              
              // Partículas flotantes
              ...List.generate(20, (index) => _buildParticle(index)),
              
              // Timeline principal
              Positioned.fill(
                child: TimelineFragment(
                  region: widget.region,
                  onCivilizationSelected: _navigateToArchaeologicalSites,
                  selectedCivilization: selectedCivilization,
                ),
              ),
              
              // Título con efecto de desvanecimiento
              Positioned(
                top: 20,
                left: 0,
                right: 0,
                child: Opacity(
                  opacity: _portalAnimation.value,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.purple.withOpacity(0.8),
                            Colors.indigo.withOpacity(0.8),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purple.withOpacity(0.3),
                            blurRadius: 15,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Text(
                        '⏳ Línea Temporal de Civilizaciones',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildParticle(int index) {
    final random = (index * 1234) % 100;
    final x = (random % 100) / 100.0;
    final y = ((random * 7) % 100) / 100.0;
    final delay = (index % 5) * 0.2;
    
    return Positioned(
      left: MediaQuery.of(context).size.width * x,
      top: MediaQuery.of(context).size.height * y,
      child: AnimatedBuilder(
        animation: _particleAnimation,
        builder: (context, child) {
          final animValue = (_particleAnimation.value - delay).clamp(0.0, 1.0);
          return Opacity(
            opacity: animValue * 0.7,
            child: Transform.scale(
              scale: animValue,
              child: Container(
                width: 4 + (random % 3),
                height: 4 + (random % 3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.amber.withOpacity(0.8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber.withOpacity(0.5),
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}