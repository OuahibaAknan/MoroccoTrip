// Modèle Destination
// C'est la fiche d'identité d'une ville touristique.
// Exemple : Fès, Marrakech, Chefchaouen...
class Destination {
  // Identifiant unique, exemple : "fes"
  final String id;

  // Nom de la ville, exemple : "Fès"
  final String nom;

  // Région de la ville, exemple : "Fès-Meknès"
  final String region;

  // Petite description affichée dans l'écran Détails
  final String description;

  // Chemin de la photo, exemple : "assets/images/fes.jpg"
  final String image;

  // Note de la destination, exemple : 4.8
  final double note;

  // Budget estimé par jour en dirhams, exemple : 600
  final int prixParJour;

  // Liste des lieux à visiter
  // Exemple : ["Médina", "Université Al Quaraouiyine"]
  final List<String> lieux;

  // Constructeur : on crée une Destination en donnant toutes ses infos.
  // "required" veut dire que l'information est obligatoire.
  Destination({
    required this.id,
    required this.nom,
    required this.region,
    required this.description,
    required this.image,
    required this.note,
    required this.prixParJour,
    required this.lieux,
  });

  // Convertit un JSON en objet Destination.
  // On utilise ça quand on lit les données des villes.
  // JSON -> Destination
  factory Destination.fromJson(Map<String, dynamic> json) {
    return Destination(
      id: json['id'],
      nom: json['nom'],
      region: json['region'],
      description: json['description'],
      image: json['image'],
      // On convertit la note en double car JSON peut donner 5 au lieu de 5.0
      note: (json['note'] as num).toDouble(),
      prixParJour: json['prixParJour'],
      // On convertit la liste JSON en List<String>
      lieux: List<String>.from(json['lieux']),
    );
  }

  // Convertit un objet Destination en JSON.
  // On utilise ça pour sauvegarder ou envoyer les données.
  // Destination -> JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'region': region,
      'description': description,
      'image': image,
      'note': note,
      'prixParJour': prixParJour,
      'lieux': lieux,
    };
  }
}