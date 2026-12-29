// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/destination.dart';

// Carte réutilisable pour afficher une destination
class DestinationCard extends StatelessWidget {
  // La ville à afficher
  final Destination destination;

  // Action quand on clique sur la carte
  final VoidCallback? onTap;

  const DestinationCard({
    super.key,
    required this.destination,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,

      // InkWell rend la carte cliquable avec un effet visuel
      child: InkWell(
        onTap: onTap,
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
                  Text(destination.region),
                  const SizedBox(height: 8),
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
      ),
    );
  }
}