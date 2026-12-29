// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/destination.dart';

// Carte réutilisable pour afficher une destination
// On l'utilise dans Home et dans Destinations
class DestinationCard extends StatelessWidget {
  // La ville à afficher dans cette carte
  final Destination destination;

  const DestinationCard({
    super.key,
    required this.destination,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      // Marges autour de la carte
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

      // Coins arrondis
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      // On coupe la photo pour qu'elle suive les coins arrondis
      clipBehavior: Clip.antiAlias,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Photo de la ville
          Image.asset(
            destination.image,
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          // Texte sous la photo
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nom + note sur la même ligne
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      destination.nom,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text('⭐ ${destination.note}'),
                  ],
                ),
                const SizedBox(height: 4),

                // Région
                Text(destination.region),
                const SizedBox(height: 8),

                // Prix par jour
                Text(
                  '${destination.prixParJour} MAD / jour',
                  style: const TextStyle(
                    color: Color(0xFFB5522D),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}