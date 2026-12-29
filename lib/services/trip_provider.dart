import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Provider de MarocTrip
// Il garde les données partagées entre tous les écrans :
// ici les favoris. Plus tard on ajoutera planning et budget.
//
// ChangeNotifier = quand une donnée change,
// il prévient les écrans pour qu'ils se mettent à jour.
class TripProvider extends ChangeNotifier {
  // Liste des identifiants des villes favorites
  // Exemple : {"fes", "chefchaouen"}
  final Set<String> _favoris = {};

  // On donne la liste des favoris en lecture seulement
  Set<String> get favoris => _favoris;

  // Vérifie si une ville est en favori
  bool estFavori(String destinationId) {
    return _favoris.contains(destinationId);
  }

  // Ajoute ou enlève une ville des favoris
  Future<void> basculerFavori(String destinationId) async {
    if (_favoris.contains(destinationId)) {
      // Déjà favori -> on l'enlève
      _favoris.remove(destinationId);
    } else {
      // Pas encore favori -> on l'ajoute
      _favoris.add(destinationId);
    }

    // On prévient les écrans du changement
    notifyListeners();

    // On sauvegarde dans le téléphone
    await _sauvegarderFavoris();
  }

  // Sauvegarde les favoris avec SharedPreferences
  Future<void> _sauvegarderFavoris() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favoris', _favoris.toList());
  }

  // Charge les favoris au démarrage de l'application
  Future<void> chargerFavoris() async {
    final prefs = await SharedPreferences.getInstance();
    final liste = prefs.getStringList('favoris') ?? [];
    _favoris
      ..clear()
      ..addAll(liste);
    notifyListeners();
  }
}