// user_entity.dart
class UserEntity {
  final String id;
  final String prenom;
  final String nom;
  final String telephone;
  final String faculte;
  final String niveau;
  final String quartier;

  const UserEntity({
    required this.id,
    required this.prenom,
    required this.nom,
    required this.telephone,
    required this.faculte,
    required this.niveau,
    required this.quartier,
  });
}
