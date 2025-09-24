import 'package:flutter/material.dart';
import 'dart:async';
import 'screens/main_map_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Timer para navegar al mapa principal después de 3 segundos
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const MainMapScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Puedes cambiar el color de fondo
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Aquí va tu imagen de splash
            // Usando la imagen MapChart_Map.png
            Image.asset(
              'assets/images/MapChart_Map.png',
              width: 600,
              height: 600,
              fit: BoxFit.contain,
              // Si la imagen no existe, mostrará un placeholder
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 500,
                  height: 500,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.image,
                    size: 200,
                    color: Colors.grey,
                  ),
                );
              },
            ),
            // Eliminamos el texto "Mi App Flutter"
          ],
        ),
      ),
    );
  }
}