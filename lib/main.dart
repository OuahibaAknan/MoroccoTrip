// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

// Point de départ de l'application
void main() {
  runApp(const MarocTripApp());
}

// Widget principal de MarocTrip
class MarocTripApp extends StatelessWidget {
  const MarocTripApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Nom de l'application
      title: 'MarocTrip',

      // On enlève le bandeau DEBUG en haut à droite
      debugShowCheckedModeBanner: false,

      // Thème Material 3 avec couleur terracotta
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB5522D), // terracotta
        ),
      ),

      // Premier écran affiché
      home: const HomeScreen(),
    );
  }
}