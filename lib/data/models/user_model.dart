// ── user_model.dart ──────────────────────────────────────────────────────────
class UserModel {
  final String id;
  final String prenom;
  final String nom;
  final String telephone;
  final String faculte;
  final String niveau;
  final String filiere;
  final String quartier;
  final bool hasMoto;
  final String? bio;
  final String? photoUrl;

  const UserModel({
    required this.id,
    required this.prenom,
    required this.nom,
    required this.telephone,
    required this.faculte,
    required this.niveau,
    required this.filiere,
    required this.quartier,
    required this.hasMoto,
    this.bio,
    this.photoUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'],
        prenom: json['prenom'],
        nom: json['nom'],
        telephone: json['telephone'],
        faculte: json['faculte'],
        niveau: json['niveau'],
        filiere: json['filiere'],
        quartier: json['quartier'],
        hasMoto: json['hasMoto'] ?? false,
        bio: json['bio'],
        photoUrl: json['photoUrl'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'prenom': prenom,
        'nom': nom,
        'telephone': telephone,
        'faculte': faculte,
        'niveau': niveau,
        'filiere': filiere,
        'quartier': quartier,
        'hasMoto': hasMoto,
        'bio': bio,
        'photoUrl': photoUrl,
      };
}
