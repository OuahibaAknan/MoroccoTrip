// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'services/trip_provider.dart';

// Point de départ de l'application
// async pour pouvoir attendre le chargement des favoris avant runApp
Future<void> main() async {
  // Indispensable avant d'utiliser SharedPreferences au démarrage
  WidgetsFlutterBinding.ensureInitialized();

  // On crée le Provider une seule fois
  final tripProvider = TripProvider();

  // On attend que les favoris sauvegardés soient bien chargés
  await tripProvider.chargerFavoris();

  runApp(
    // ChangeNotifierProvider.value rend ce même Provider
    // disponible dans tous les écrans de l'app
    ChangeNotifierProvider.value(
      value: tripProvider,
      child: const MarocTripApp(),
    ),
  );
}

// Widget principal de MarocTrip
class MarocTripApp extends StatelessWidget {
  const MarocTripApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MarocTrip',
      debugShowCheckedModeBanner: false,

      // Thème Material 3 terracotta
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB5522D),
        ),
      ),

      home: const HomeScreen(),
    );
  }
}