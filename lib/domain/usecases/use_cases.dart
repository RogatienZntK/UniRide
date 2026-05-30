// get_annonces_usecase.dart
// TODO: Inject AnnonceRepository and call repository.getAnnonces(faculte)
abstract class GetAnnoncesUseCase {
  Future<List<dynamic>> call(String faculte);
}

// publier_trajet_usecase.dart
abstract class PublierTrajetUseCase {
  Future<void> call(Map<String, dynamic> trajetData);
}

// rechercher_etudiant_usecase.dart
abstract class RechercherEtudiantUseCase {
  Future<List<dynamic>> call({String? faculte, String? niveau, bool? motoOnly});
}

// get_ressources_usecase.dart
abstract class GetRessourcesUseCase {
  Future<List<dynamic>> call({String? faculte, String? niveau});
}
