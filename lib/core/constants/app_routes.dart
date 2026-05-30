class AppRoutes {
  AppRoutes._();

  // Auth
  static const String splash = '/';
  static const String login = '/login';
  static const String otp = '/otp';
  static const String setupStep1 = '/setup/step1';
  static const String setupStep2 = '/setup/step2';

  // Main tabs
  static const String home = '/home';
  static const String carte = '/carte';
  static const String trajets = '/trajets';
  static const String infos = '/infos';
  static const String bibliotheque = '/bibliotheque';
  static const String profil = '/profil';

  // Covoiturage
  static const String publierTrajet = '/trajets/publier';
  static const String demanderTrajet = '/trajets/demander';

  // Infos campus
  static const String infosCampus = '/infos/campus';
  static const String annonceDetail = '/infos/detail';
  static const String nouvelleAnnonce = '/infos/nouvelle';
  static const String notifications = '/notifications';

  // Bibliothèque
  static const String bibliothequeDetail = '/bibliotheque/detail';

  // Profil
  static const String profilDetail = '/profil/detail';
  static const String parametres = '/profil/parametres';
  static const String centreAide = '/profil/centre-aide';

  // Aînés
  static const String aines = '/aines';
}
