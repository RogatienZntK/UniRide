abstract class Failure {
  final String message;
  const Failure(this.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'Pas de connexion internet']) : super(message);
}

class AuthFailure extends Failure {
  const AuthFailure([String message = 'Erreur d\'authentification']) : super(message);
}

class ServerFailure extends Failure {
  const ServerFailure([String message = 'Erreur serveur']) : super(message);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure([String message = 'Ressource introuvable']) : super(message);
}
