// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../data/destinations_data.dart';
import '../widgets/destination_card.dart';
import 'destination_details_screen.dart';

// Écran d'accueil de MarocTrip
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MarocTrip'),
      ),

      // Liste des cartes destinations
      body: ListView.builder(
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          // La ville à cette position
          final destination = destinations[index];

          return DestinationCard(
            destination: destination,

            // Au clic, on ouvre l'écran Détails de cette ville
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DestinationDetailsScreen(
                    destination: destination,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}