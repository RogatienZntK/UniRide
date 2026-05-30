class EtudiantModel {
  final String id;
  final String prenom;
  final String nom;
  final String faculte;
  final String filiere;
  final String niveau;
  final String quartier;
  final bool hasMoto;
  final bool isAine;
  final bool isDisponible;
  final String telephone;
  final String? photoUrl;
  final double? latitude;
  final double? longitude;

  const EtudiantModel({
    required this.id,
    required this.prenom,
    required this.nom,
    required this.faculte,
    required this.filiere,
    required this.niveau,
    required this.quartier,
    required this.hasMoto,
    required this.isAine,
    required this.isDisponible,
    required this.telephone,
    this.photoUrl,
    this.latitude,
    this.longitude,
  });

  String get nomComplet => '$prenom $nom';
  String get initiale => prenom.isNotEmpty ? prenom[0].toUpperCase() : '?';

  factory EtudiantModel.fromJson(Map<String, dynamic> json) => EtudiantModel(
        id: json['id'],
        prenom: json['prenom'],
        nom: json['nom'],
        faculte: json['faculte'],
        filiere: json['filiere'],
        niveau: json['niveau'],
        quartier: json['quartier'],
        hasMoto: json['hasMoto'] ?? false,
        isAine: json['isAine'] ?? false,
        isDisponible: json['isDisponible'] ?? true,
        telephone: json['telephone'],
        photoUrl: json['photoUrl'],
        latitude: json['latitude']?.toDouble(),
        longitude: json['longitude']?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'prenom': prenom,
        'nom': nom,
        'faculte': faculte,
        'filiere': filiere,
        'niveau': niveau,
        'quartier': quartier,
        'hasMoto': hasMoto,
        'isAine': isAine,
        'isDisponible': isDisponible,
        'telephone': telephone,
        'photoUrl': photoUrl,
        'latitude': latitude,
        'longitude': longitude,
      };
}
