import 'package:flutter/material.dart';
import '../models/cultural_region.dart';
import '../fragments/map_fragment.dart';
import '../fragments/info_panel_fragment.dart';
import 'civilization_screen.dart';

class MainMapScreen extends StatefulWidget {
  const MainMapScreen({super.key});

  @override
  State<MainMapScreen> createState() => _MainMapScreenState();
}

class _MainMapScreenState extends State<MainMapScreen> 
    with TickerProviderStateMixin {
  
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  CulturalRegion? _selectedRegion;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onRegionSelected(CulturalRegion region) {
    setState(() {
      _selectedRegion = region;
    });
    
    // Efecto de zoom y navegación
    _animationController.reverse().then((_) {
      Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              CivilizationScreen(region: region),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(0.0, 1.0);
            const end = Offset.zero;
            const curve = Curves.easeInOutCubic;

            var tween = Tween(begin: begin, end: end).chain(
              CurveTween(curve: curve),
            );

            return SlideTransition(
              position: animation.drive(tween),
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 1000),
        ),
      ).then((_) {
        // Restaurar animación cuando regrese
        _animationController.forward();
        setState(() {
          _selectedRegion = null;
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1a1a2e),
      appBar: AppBar(
        title: const Text(
          'Civilizaciones Prehispánicas de México',
          style: TextStyle(
            color: Colors.amber,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF16213e),
        elevation: 0,
        centerTitle: true,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Stack(
          children: [
            // Fondo con gradiente
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF1a1a2e),
                    Color(0xFF16213e),
                    Color(0xFF0f3460),
                  ],
                ),
              ),
            ),
            
            // Fragment del mapa
            Positioned.fill(
              child: MapFragment(
                onRegionSelected: _onRegionSelected,
                selectedRegion: _selectedRegion,
              ),
            ),
            
            // Panel de información lateral
            if (_selectedRegion != null)
              Positioned(
                right: 16,
                top: 100,
                bottom: 100,
                width: MediaQuery.of(context).size.width * 0.35,
                child: InfoPanelFragment(region: _selectedRegion!),
              ),
          ],
        ),
      ),
    );
  }
}