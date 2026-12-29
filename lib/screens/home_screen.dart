// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../data/destinations_data.dart';
import '../widgets/destination_card.dart';

// Écran d'accueil de MarocTrip
// Il affiche la liste des destinations avec leurs photos
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre du haut
      appBar: AppBar(
        title: const Text('MarocTrip'),
      ),

      // Liste défilante des cartes destinations
      body: ListView.builder(
        // Nombre de villes
        itemCount: destinations.length,

        // Une carte par ville
        itemBuilder: (context, index) {
          return DestinationCard(
            destination: destinations[index],
          );
        },
      ),
    );
  }
}