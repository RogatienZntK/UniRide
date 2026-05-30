import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'core/constants/app_routes.dart';
import 'core/theme/app_theme.dart';

// Auth
import 'features/auth/presentation/pages/splash_page.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/otp_page.dart';
import 'features/auth/presentation/pages/setup_step1_page.dart';
import 'features/auth/presentation/pages/setup_step2_page.dart';

// Main screens
import 'features/annonces/presentation/pages/home_page.dart';
import 'features/annonces/presentation/pages/infos_page.dart';
import 'features/annonces/presentation/pages/infos_campus_page.dart';
import 'features/annonces/presentation/pages/annonce_detail_page.dart';
import 'features/annonces/presentation/pages/nouvelle_annonce_page.dart';

// Etudiants
import 'features/etudiants/presentation/pages/carte_page.dart';
import 'features/etudiants/presentation/pages/aines_page.dart';

// Covoiturage
import 'features/covoiturage/presentation/pages/trajets_page.dart';
import 'features/covoiturage/presentation/pages/publier_trajet_page.dart';
import 'features/covoiturage/presentation/pages/demander_trajet_page.dart';

// Bibliothèque
import 'features/bibliotheque/presentation/pages/bibliotheque_page.dart';

// Profil
import 'features/profil/presentation/pages/profil_page.dart';

// Paramètres
import 'features/parametres/presentation/pages/parametres_page.dart';
import 'features/parametres/presentation/pages/centre_aide_page.dart';

// Notifications
import 'features/notifications/presentation/pages/notifications_page.dart';

class UniRideApp extends StatelessWidget {
  UniRideApp({super.key});

  final GoRouter _router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      // Auth flow
      GoRoute(path: AppRoutes.splash,         builder: (_, __) => const SplashPage()),
      GoRoute(path: AppRoutes.login,          builder: (_, __) => const LoginPage()),
      GoRoute(path: AppRoutes.otp,            builder: (_, __) => const OtpPage()),
      GoRoute(path: AppRoutes.setupStep1,     builder: (_, __) => const SetupStep1Page()),
      GoRoute(path: AppRoutes.setupStep2,     builder: (_, __) => const SetupStep2Page()),

      // Main tabs
      GoRoute(path: AppRoutes.home,           builder: (_, __) => const HomePage()),
      GoRoute(path: AppRoutes.carte,          builder: (_, __) => const CartePage()),
      GoRoute(path: AppRoutes.aines,          builder: (_, __) => const AinesPage()),
      GoRoute(path: AppRoutes.trajets,        builder: (_, __) => const TrajetsPage()),
      GoRoute(path: AppRoutes.infos,          builder: (_, __) => const InfosPage()),
      GoRoute(path: AppRoutes.bibliotheque,   builder: (_, __) => const BibliotequePage()),
      GoRoute(path: AppRoutes.profil,         builder: (_, __) => const ProfilPage()),

      // Sub-screens
      GoRoute(path: AppRoutes.publierTrajet,  builder: (_, __) => const PublierTrajetPage()),
      GoRoute(path: AppRoutes.demanderTrajet, builder: (_, __) => const DemanderTrajetPage()),
      GoRoute(path: AppRoutes.infosCampus,    builder: (_, __) => const InfosCampusPage()),
      GoRoute(path: AppRoutes.annonceDetail,  builder: (_, __) => const AnnonceDetailPage()),
      GoRoute(path: AppRoutes.nouvelleAnnonce,builder: (_, __) => const NouvelleAnnoncePage()),
      GoRoute(path: AppRoutes.notifications,  builder: (_, __) => const NotificationsPage()),
      GoRoute(path: AppRoutes.parametres,     builder: (_, __) => const ParametresPage()),
      GoRoute(path: AppRoutes.centreAide,     builder: (_, __) => const CentreAidePage()),
      GoRoute(path: AppRoutes.profilDetail,   builder: (_, __) => const ProfilPage()),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'UniRide',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: _router,
    );
  }
}
