class TrajetModel {
  final String id;
  final String conducteurId;
  final String conducteurNom;
  final String vehicule;
  final String depart;
  final String destination;
  final String heureDepart;
  final int placesDisponibles;
  final bool isMoto;
  final DateTime date;

  const TrajetModel({
    required this.id,
    required this.conducteurId,
    required this.conducteurNom,
    required this.vehicule,
    required this.depart,
    required this.destination,
    required this.heureDepart,
    required this.placesDisponibles,
    required this.isMoto,
    required this.date,
  });

  factory TrajetModel.fromJson(Map<String, dynamic> json) => TrajetModel(
        id: json['id'],
        conducteurId: json['conducteurId'],
        conducteurNom: json['conducteurNom'],
        vehicule: json['vehicule'],
        depart: json['depart'],
        destination: json['destination'],
        heureDepart: json['heureDepart'],
        placesDisponibles: json['placesDisponibles'],
        isMoto: json['isMoto'] ?? false,
        date: DateTime.parse(json['date']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'conducteurId': conducteurId,
        'conducteurNom': conducteurNom,
        'vehicule': vehicule,
        'depart': depart,
        'destination': destination,
        'heureDepart': heureDepart,
        'placesDisponibles': placesDisponibles,
        'isMoto': isMoto,
        'date': date.toIso8601String(),
      };
}
