# 🚀 UniRide API — Backend Laravel 11

Backend REST API complet pour l'application mobile UniRide.

---

## ⚡ Installation rapide

```bash
# 1. Créer le projet Laravel
composer create-project laravel/laravel uniride-api
cd uniride-api

# 2. Copier les fichiers générés dans le projet
# (remplacer les fichiers existants par ceux fournis)

# 3. Installer les dépendances
composer require laravel/sanctum

# 4. Configurer l'environnement
cp .env.example .env
php artisan key:generate

# 5. Créer la base de données MySQL
mysql -u root -e "CREATE DATABASE uniride_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

# 6. Lancer les migrations + seeders
php artisan migrate --seed

# 7. Lier le storage public
php artisan storage:link

# 8. Démarrer le serveur
php artisan serve
```

---

## 📌 Endpoints API — `BASE_URL/api/v1`

### 🔐 Auth (public)
| Méthode | URL | Description |
|---------|-----|-------------|
| POST | `/auth/otp/send` | Envoyer OTP par SMS |
| POST | `/auth/otp/verify` | Vérifier OTP → retourne token |
| GET | `/auth/me` | Profil utilisateur connecté |
| POST | `/auth/logout` | Déconnexion |

### 👤 Setup Profil
| Méthode | URL | Description |
|---------|-----|-------------|
| POST | `/setup/step1` | Prénom, nom, photo |
| POST | `/setup/step2` | Faculté, niveau, quartier, moto |

### 🚗 Trajets
| Méthode | URL | Description |
|---------|-----|-------------|
| GET | `/trajets` | Liste filtrée (faculté, type, GPS) |
| POST | `/trajets` | Publier un trajet |
| GET | `/trajets/{id}` | Détail d'un trajet |
| PUT | `/trajets/{id}` | Modifier un trajet |
| DELETE | `/trajets/{id}` | Supprimer |
| GET | `/trajets/mes-trajets` | Mes trajets (conducteur) |
| GET | `/trajets/proches` | Trajets proches (GPS) |
| POST | `/trajets/{id}/annuler` | Annuler un trajet |

### 📋 Réservations
| Méthode | URL | Description |
|---------|-----|-------------|
| GET | `/reservations` | Mes réservations |
| POST | `/reservations` | Réserver un trajet |
| GET | `/reservations/{id}` | Détail |
| POST | `/reservations/{id}/confirmer` | Confirmer (conducteur) |
| POST | `/reservations/{id}/annuler` | Annuler |

### 📣 Demandes de trajet
| Méthode | URL | Description |
|---------|-----|-------------|
| GET | `/demandes` | Liste des demandes actives |
| POST | `/demandes` | Publier une demande |
| DELETE | `/demandes/{id}` | Retirer une demande |

### ⭐ Évaluations
| Méthode | URL | Description |
|---------|-----|-------------|
| POST | `/evaluations` | Évaluer conducteur/passager |
| GET | `/evaluations/{userId}` | Évaluations d'un user |

### 📢 Annonces campus
| Méthode | URL | Description |
|---------|-----|-------------|
| GET | `/annonces` | Fil d'annonces (filtres: faculte_id, type) |
| POST | `/annonces` | Publier annonce (délégué) |
| GET | `/annonces/{id}` | Détail annonce |
| POST | `/annonces/{id}/confirmer` | Confirmer/retirer confirmation |
| POST | `/annonces/{id}/signaler` | Signaler |
| GET | `/annonces/{id}/commentaires` | Commentaires |
| POST | `/annonces/{id}/commentaires` | Ajouter commentaire |
| DELETE | `/annonces/{id}/commentaires/{cid}` | Supprimer commentaire |

### 📚 Bibliothèque
| Méthode | URL | Description |
|---------|-----|-------------|
| GET | `/ressources` | Liste (filtres: faculte_id, niveau, matiere) |
| GET | `/ressources/{id}` | Détail + compteur téléchargement |
| POST | `/ressources/soumettre` | Soumettre un lien Drive |
| GET | `/ressources/mes-soumissions` | Mes soumissions |

### 🗺️ Étudiants / Carte
| Méthode | URL | Description |
|---------|-----|-------------|
| GET | `/etudiants` | Liste étudiants filtrée |
| GET | `/etudiants/{id}` | Profil public |
| GET | `/etudiants/carte` | Positions GPS (rayon km) |
| GET | `/etudiants/aines` | Rechercher aînés |
| POST | `/etudiants/position` | Mettre à jour position GPS |

### 👤 Profil
| Méthode | URL | Description |
|---------|-----|-------------|
| GET | `/profil` | Mon profil complet |
| PUT | `/profil` | Modifier profil |
| POST | `/profil/photo` | Changer photo |
| GET | `/profil/parametres` | Paramètres confidentialité |
| PUT | `/profil/parametres` | Modifier paramètres |
| DELETE | `/profil/compte` | Supprimer compte |

### 🔔 Notifications
| Méthode | URL | Description |
|---------|-----|-------------|
| GET | `/notifications` | Mes notifications |
| POST | `/notifications/lire/{id}` | Marquer comme lu |
| POST | `/notifications/lire-tout` | Tout marquer lu |
| POST | `/notifications/fcm-token` | Enregistrer token FCM |

### 🛠️ Admin
| Méthode | URL | Description |
|---------|-----|-------------|
| GET | `/admin/dashboard` | Statistiques globales |
| GET | `/admin/soumissions` | Soumissions ressources |
| POST | `/admin/soumissions/{id}/approuver` | Approuver ressource |
| POST | `/admin/soumissions/{id}/rejeter` | Rejeter ressource |
| POST | `/admin/annonces/{id}/deflaguer` | Restaurer annonce flaggée |

---

## 🏗️ Architecture

```
uniride-api/
├── app/
│   ├── Enums/            → StatutTrajet, TypeAnnonce, NiveauEtude...
│   ├── Exceptions/       → Handler API JSON global
│   ├── Http/
│   │   ├── Controllers/API/   → Auth, Covoiturage, Annonces, Bibliothèque...
│   │   ├── Middleware/        → profil.complete, delegue.verifie, admin
│   │   ├── Requests/          → Validation FormRequest par feature
│   │   └── Resources/         → Transformation JSON des modèles
│   ├── Models/           → 14 modèles Eloquent avec relations
│   ├── Policies/         → Autorisations TrajetPolicy, AnnoncePolicy...
│   ├── Services/         → Logique métier (OtpService, TrajetService...)
│   └── Traits/           → ApiResponseTrait
├── database/
│   ├── migrations/       → 5 fichiers ordonnés
│   └── seeders/          → Données UAC réelles
└── routes/
    ├── api.php           → Point d'entrée versionné
    └── api_v1.php        → Toutes les routes v1
```

---

## 🔒 Authentification

Toutes les routes protégées nécessitent le header :
```
Authorization: Bearer {token}
Content-Type: application/json
Accept: application/json
```

Le token est obtenu via `POST /api/v1/auth/otp/verify`.

---

## 📦 Format de réponse standard

```json
{
  "success": true,
  "message": "Succès",
  "data": { ... }
}
```

Erreur :
```json
{
  "success": false,
  "message": "Erreur de validation.",
  "errors": { "champ": ["Message d'erreur"] }
}
```

---

## 🧪 Comptes de test (après seeder)

| Téléphone | Rôle | Faculté |
|-----------|------|---------|
| +22901000000 | Admin + Délégué | FASEG |
| +22901000001 | Délégué | FSA |
| +22901000002 | Étudiant (moto) | FLASH |
| +22901000003 | Délégué (moto) | EPAC |
| +22901000004 | Étudiant | FSA |
| +22901000005 | Étudiant | FASEG |

> En développement, le code OTP est loggé dans `storage/logs/laravel.log`.
