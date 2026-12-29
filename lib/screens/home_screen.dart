// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../data/destinations_data.dart';

// Écran d'accueil de MarocTrip
// Pour l'instant, il affiche juste la liste des villes.
// On ajoutera les photos et le design juste après.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre du haut
      appBar: AppBar(
        title: const Text('MarocTrip'),
      ),

      // Corps de l'écran : liste défilante des destinations
      body: ListView.builder(
        // Nombre de villes à afficher
        itemCount: destinations.length,

        // Construction de chaque ligne de la liste
        itemBuilder: (context, index) {
          // La ville à cette position
          final destination = destinations[index];

          return ListTile(
            // Icône à gauche
            leading: const Icon(Icons.place),

            // Nom de la ville
            title: Text(destination.nom),

            // Région + note en dessous
            subtitle: Text('${destination.region} • ⭐ ${destination.note}'),

            // Prix à droite
            trailing: Text('${destination.prixParJour} MAD/jour'),
          );
        },
      ),
    );
  }
}