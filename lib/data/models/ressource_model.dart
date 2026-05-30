class RessourceModel {
  final String id;
  final String titre;
  final String matiere;
  final String faculte;
  final String niveau;
  final String driveUrl;
  final int nombreFichiers;

  const RessourceModel({
    required this.id,
    required this.titre,
    required this.matiere,
    required this.faculte,
    required this.niveau,
    required this.driveUrl,
    required this.nombreFichiers,
  });

  factory RessourceModel.fromJson(Map<String, dynamic> json) => RessourceModel(
        id: json['id'],
        titre: json['titre'],
        matiere: json['matiere'],
        faculte: json['faculte'],
        niveau: json['niveau'],
        driveUrl: json['driveUrl'],
        nombreFichiers: json['nombreFichiers'] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'titre': titre,
        'matiere': matiere,
        'faculte': faculte,
        'niveau': niveau,
        'driveUrl': driveUrl,
        'nombreFichiers': nombreFichiers,
      };
}
