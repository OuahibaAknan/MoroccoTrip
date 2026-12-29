import '../models/destination.dart';

// Données des destinations en format JSON
// Plus tard, ces données pourraient venir d'une API ou d'un fichier JSON.
// Pour la V1, elles sont directement dans l'application.
final List<Map<String, dynamic>> destinationsJson = [
  {
    'id': 'marrakech',
    'nom': 'Marrakech',
    'region': 'Marrakech-Safi',
    'description': 'Ville rouge, souks, jardins et place Jemaa el-Fna.',
    'image': 'assets/images/marrakech.jpg',
    'note': 4.8,
    'prixParJour': 700,
    'lieux': ['Jemaa el-Fna', 'Jardin Majorelle', 'Palais Bahia'],
  },
  {
    'id': 'fes',
    'nom': 'Fès',
    'region': 'Fès-Meknès',
    'description': 'Capitale spirituelle, médina historique et artisanat.',
    'image': 'assets/images/fes.jpg',
    'note': 4.7,
    'prixParJour': 550,
    'lieux': ['Médina de Fès', 'Bab Bou Jeloud', 'Tanneries'],
  },
  {
    'id': 'casablanca',
    'nom': 'Casablanca',
    'region': 'Casablanca-Settat',
    'description': 'Grande ville moderne, corniche et Mosquée Hassan II.',
    'image': 'assets/images/casablanca.jpg',
    'note': 4.5,
    'prixParJour': 650,
    'lieux': ['Mosquée Hassan II', 'Corniche Ain Diab', 'Habous'],
  },
  {
    'id': 'rabat',
    'nom': 'Rabat',
    'region': 'Rabat-Salé-Kénitra',
    'description': 'Capitale du Maroc, calme, propre et historique.',
    'image': 'assets/images/rabat.jpg',
    'note': 4.6,
    'prixParJour': 600,
    'lieux': ['Tour Hassan', 'Kasbah des Oudayas', 'Mausolée Mohammed V'],
  },
  {
    'id': 'chefchaouen',
    'nom': 'Chefchaouen',
    'region': 'Tanger-Tétouan-Al Hoceïma',
    'description': 'La ville bleue dans les montagnes du Rif.',
    'image': 'assets/images/chefchaouen.jpg',
    'note': 4.9,
    'prixParJour': 450,
    'lieux': ['Médina bleue', 'Ras El Ma', 'Place Outa el Hammam'],
  },
  {
    'id': 'agadir',
    'nom': 'Agadir',
    'region': 'Souss-Massa',
    'description': 'Plages, soleil et corniche pour se détendre.',
    'image': 'assets/images/agadir.jpg',
    'note': 4.4,
    'prixParJour': 600,
    'lieux': ['Plage d\'Agadir', 'Corniche', 'Kasbah Agadir Oufella'],
  },
];

// On transforme chaque JSON en objet Destination
// Résultat : une liste propre que les écrans peuvent afficher
final List<Destination> destinations = destinationsJson
    .map((json) => Destination.fromJson(json))
    .toList();