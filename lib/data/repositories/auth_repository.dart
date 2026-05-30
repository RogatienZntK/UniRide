/// Interface du dépôt d'authentification.
/// L'implémentation concrète utilisera Firebase Auth.
abstract class AuthRepository {
  /// Envoie le code OTP au numéro donné
  Future<void> sendOtp(String phoneNumber);

  /// Vérifie le code OTP et retourne l'uid Firebase si OK
  Future<String> verifyOtp(String otp);

  /// Déconnecte l'utilisateur courant
  Future<void> signOut();

  /// Retourne l'uid de l'utilisateur connecté, ou null si non connecté
  String? get currentUserId;
}
