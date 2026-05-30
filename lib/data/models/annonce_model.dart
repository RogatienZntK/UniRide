enum AnnonceType { urgent, evenement, info, avis }

class AnnonceModel {
  final String id;
  final String titre;
  final String contenu;
  final AnnonceType type;
  final String faculte;
  final DateTime createdAt;

  const AnnonceModel({
    required this.id,
    required this.titre,
    required this.contenu,
    required this.type,
    required this.faculte,
    required this.createdAt,
  });

  factory AnnonceModel.fromJson(Map<String, dynamic> json) => AnnonceModel(
        id: json['id'],
        titre: json['titre'],
        contenu: json['contenu'],
        type: AnnonceType.values.firstWhere((e) => e.name == json['type'], orElse: () => AnnonceType.info),
        faculte: json['faculte'],
        createdAt: DateTime.parse(json['createdAt']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'titre': titre,
        'contenu': contenu,
        'type': type.name,
        'faculte': faculte,
        'createdAt': createdAt.toIso8601String(),
      };
}
