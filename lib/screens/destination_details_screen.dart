// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/destination.dart';
import '../services/trip_provider.dart';

// Écran Détails d'une destination
class DestinationDetailsScreen extends StatelessWidget {
  final Destination destination;

  const DestinationDetailsScreen({
    super.key,
    required this.destination,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(destination.nom),

        // Bouton favori en haut à droite
        actions: [
          // Consumer écoute TripProvider
          // Quand les favoris changent, le cœur se met à jour
          Consumer<TripProvider>(
            builder: (context, tripProvider, child) {
              final estFavori = tripProvider.estFavori(destination.id);

              return IconButton(
                // Cœur plein si favori, cœur vide sinon
                icon: Icon(
                  estFavori ? Icons.favorite : Icons.favorite_border,
                  color: estFavori ? Colors.red : null,
                ),

                // Au clic, on ajoute ou on enlève des favoris
                onPressed: () {
                  tripProvider.basculerFavori(destination.id);
                },
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              destination.image,
              height: 280,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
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
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('⭐ ${destination.note}'),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(destination.region),
                  const SizedBox(height: 16),
                  Text(
                    destination.description,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Lieux à visiter',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...destination.lieux.map(
                    (lieu) => ListTile(
                      leading: const Icon(
                        Icons.place,
                        color: Color(0xFFB5522D),
                      ),
                      title: Text(lieu),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Budget estimé : ${destination.prixParJour} MAD / jour',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFB5522D),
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