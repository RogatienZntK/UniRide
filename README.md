# 🚀 UniRide — Application mobile Flutter

> Le réseau étudiant qui te connecte et te déplace

## 📱 Aperçu

UniRide est une application mobile Flutter conçue pour les étudiants de l'Université d'Abomey-Calavi (UAC). Elle résout 5 problèmes concrets :

| Problème | Solution UniRide |
|----------|-----------------|
| Groupes WhatsApp surchargés | Fil d'annonces structuré par faculté |
| L1 perdus sans repères | Carte des étudiants + recherche d'aînés |
| Trouver un tuteur impossible | Intégration Amphix (tutorat) |
| Déplacements coûteux | Covoiturage léger entre étudiants |
| Ressources éparpillées | Bibliothèque numérique par matière |

---

## 🗂️ Structure du projet

```
uniride/
├── lib/
│   ├── main.dart                        → Point d'entrée
│   ├── app.dart                         → GoRouter + MaterialApp
│   ├── core/
│   │   ├── constants/
│   │   │   ├── app_colors.dart          → Palette de couleurs
│   │   │   ├── app_routes.dart          → Toutes les routes
│   │   │   └── app_strings.dart         → Textes de l'app
│   │   ├── theme/
│   │   │   └── app_theme.dart           → Thème Material 3
│   │   ├── utils/
│   │   │   ├── validators.dart          → Validation formulaires
│   │   │   └── helpers.dart             → Fonctions utilitaires
│   │   └── errors/
│   │       └── failures.dart            → Gestion d'erreurs
│   ├── data/
│   │   ├── models/
│   │   │   ├── user_model.dart
│   │   │   ├── trajet_model.dart
│   │   │   ├── annonce_model.dart
│   │   │   ├── ressource_model.dart
│   │   │   └── etudiant_model.dart
│   │   ├── repositories/
│   │   │   └── auth_repository.dart     → Interface auth
│   │   └── datasources/remote/          → Firebase sources (à implémenter)
│   ├── domain/
│   │   ├── entities/
│   │   │   └── user_entity.dart
│   │   └── usecases/
│   │       └── use_cases.dart           → Interfaces use cases
│   ├── features/
│   │   ├── auth/presentation/pages/
│   │   │   ├── splash_page.dart         ✅ Écran d'accueil
│   │   │   ├── login_page.dart          ✅ Saisie numéro
│   │   │   ├── otp_page.dart            ✅ Vérification OTP
│   │   │   ├── setup_step1_page.dart    ✅ Profil étape 1
│   │   │   └── setup_step2_page.dart    ✅ Profil étape 2
│   │   ├── annonces/presentation/pages/
│   │   │   ├── home_page.dart           ✅ Accueil
│   │   │   └── infos_page.dart          ✅ Annonces faculté
│   │   ├── etudiants/presentation/pages/
│   │   │   ├── carte_page.dart          ✅ Carte interactive
│   │   │   └── aines_page.dart          ✅ Recherche aînés
│   │   ├── covoiturage/presentation/pages/
│   │   │   └── trajets_page.dart        ✅ Trajets + publication
│   │   ├── bibliotheque/presentation/pages/
│   │   │   └── bibliotheque_page.dart   ✅ Ressources Drive
│   │   └── profil/presentation/pages/
│   │       └── profil_page.dart         ✅ Profil utilisateur
│   └── shared/
│       ├── widgets/
│       │   ├── custom_button.dart       → Boutons réutilisables
│       │   └── shared_widgets.dart      → Badge, Loading, Empty, TextField
│       └── layouts/
│           └── main_layout.dart         → Layout avec BottomNav
└── assets/
    ├── images/
    ├── icons/
    └── fonts/
```

---

## ⚙️ Installation

### 1. Prérequis
- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0
- Android Studio / VS Code

### 2. Cloner et installer
```bash
cd uniride
flutter pub get
flutter run
```

### 3. Dépendances utilisées
| Package | Usage |
|---------|-------|
| `go_router` | Navigation déclarative |
| `google_fonts` | Police Outfit |
| `flutter_riverpod` | Gestion d'état |
| `url_launcher` | Ouvrir WhatsApp |

---

## 🎨 Design System

| Élément | Valeur |
|---------|--------|
| Couleur primaire | `#2563EB` (Bleu UAC) |
| Accent | `#F59E0B` (Orange) |
| Succès | `#16A34A` (Vert) |
| Police | Outfit (Google Fonts) |
| Radius | 12px (cards), 50px (boutons) |

---

## 🔗 Prochaines étapes Firebase

1. Ajouter `google-services.json` dans `android/app/`
2. Implémenter `FirebaseAuthSource` dans `data/datasources/remote/`
3. Implémenter les repositories concrets
4. Connecter Firestore pour annonces, trajets, étudiants
5. Intégrer `firebase_storage` pour les photos de profil

---

## 📞 Contact
Développé pour l'UAC · Partenaire : Amphix (tutorat)
