<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\API\Auth\{AuthController, OtpController, ProfilSetupController};
use App\Http\Controllers\API\Covoiturage\{TrajetController, ReservationController, DemandeTrajetController, EvaluationController};
use App\Http\Controllers\API\Annonces\{AnnonceController, ConfirmationController, CommentaireController};
use App\Http\Controllers\API\Bibliotheque\{RessourceController, SoumissionController};
use App\Http\Controllers\API\Etudiants\{EtudiantController, CarteController, AineController};
use App\Http\Controllers\API\Notifications\NotificationController;
use App\Http\Controllers\API\Profil\{ProfilController, ParametresController};
use App\Http\Controllers\API\Admin\{DashboardController, AdminRessourceController};

// ════════════════════════════════════════════════════
// AUTH PUBLIQUE (sans token)
// ════════════════════════════════════════════════════
Route::prefix('auth')->group(function () {
    Route::post('/otp/send',   [OtpController::class, 'send']);
    Route::post('/otp/verify', [OtpController::class, 'verify']);
});

// ════════════════════════════════════════════════════
// ROUTES AVEC TOKEN SANCTUM
// ════════════════════════════════════════════════════
Route::middleware('auth:sanctum')->group(function () {

    // ── Auth ─────────────────────────────────────────
    Route::get('/auth/me',     [AuthController::class, 'me']);
    Route::post('/auth/logout',[AuthController::class, 'logout']);

    // ── Setup profil (ne nécessite pas profil_complete) ──
    Route::prefix('setup')->group(function () {
        Route::post('/step1', [ProfilSetupController::class, 'step1']);
        Route::post('/step2', [ProfilSetupController::class, 'step2']);
    });

    // ════════════════════════════════════════════════
    // ROUTES QUI NÉCESSITENT UN PROFIL COMPLET
    // ════════════════════════════════════════════════
    Route::middleware('profil.complete')->group(function () {

        // ── Trajets ──────────────────────────────────
        Route::prefix('trajets')->group(function () {
            Route::get('/',              [TrajetController::class, 'index']);
            Route::post('/',             [TrajetController::class, 'store']);
            Route::get('/mes-trajets',   [TrajetController::class, 'mesTrajets']);
            Route::get('/proches',       [TrajetController::class, 'proches']);
            Route::get('/{id}',          [TrajetController::class, 'show']);
            Route::put('/{id}',          [TrajetController::class, 'update']);
            Route::delete('/{id}',       [TrajetController::class, 'destroy']);
            Route::post('/{id}/annuler', [TrajetController::class, 'annuler']);
        });

        // ── Réservations ─────────────────────────────
        Route::prefix('reservations')->group(function () {
            Route::get('/',                    [ReservationController::class, 'index']);
            Route::post('/',                   [ReservationController::class, 'store']);
            Route::get('/{id}',                [ReservationController::class, 'show']);
            Route::post('/{id}/confirmer',     [ReservationController::class, 'confirmer']);
            Route::post('/{id}/annuler',       [ReservationController::class, 'annuler']);
        });

        // ── Demandes de trajet ────────────────────────
        Route::prefix('demandes')->group(function () {
            Route::get('/',        [DemandeTrajetController::class, 'index']);
            Route::post('/',       [DemandeTrajetController::class, 'store']);
            Route::get('/{id}',    [DemandeTrajetController::class, 'show']);
            Route::delete('/{id}', [DemandeTrajetController::class, 'destroy']);
        });

        // ── Évaluations ──────────────────────────────
        Route::post('/evaluations',          [EvaluationController::class, 'store']);
        Route::get('/evaluations/{userId}',  [EvaluationController::class, 'byUser']);

        // ── Annonces ─────────────────────────────────
        Route::prefix('annonces')->group(function () {
            Route::get('/',                 [AnnonceController::class, 'index']);
            Route::post('/',                [AnnonceController::class, 'store'])->middleware('delegue.verifie');
            Route::get('/{id}',             [AnnonceController::class, 'show']);
            Route::put('/{id}',             [AnnonceController::class, 'update'])->middleware('delegue.verifie');
            Route::delete('/{id}',          [AnnonceController::class, 'destroy']);
            Route::post('/{id}/confirmer',  [ConfirmationController::class, 'confirmer']);
            Route::delete('/{id}/confirmer',[ConfirmationController::class, 'retirer']);
            Route::post('/{id}/signaler',   [AnnonceController::class, 'signaler']);
        });

        // ── Commentaires ─────────────────────────────
        Route::prefix('annonces/{annonceId}/commentaires')->group(function () {
            Route::get('/',        [CommentaireController::class, 'index']);
            Route::post('/',       [CommentaireController::class, 'store']);
            Route::delete('/{id}', [CommentaireController::class, 'destroy']);
        });

        // ── Bibliothèque ─────────────────────────────
        Route::prefix('ressources')->group(function () {
            Route::get('/',               [RessourceController::class, 'index']);
            Route::get('/{id}',           [RessourceController::class, 'show']);
            Route::post('/soumettre',     [SoumissionController::class, 'store']);
            Route::get('/mes-soumissions',[SoumissionController::class, 'mesSoumissions']);
        });

        // ── Étudiants / Carte ─────────────────────────
        Route::prefix('etudiants')->group(function () {
            Route::get('/',          [EtudiantController::class, 'index']);
            Route::get('/carte',     [CarteController::class, 'index']);
            Route::get('/aines',     [AineController::class, 'index']);
            Route::get('/{id}',      [EtudiantController::class, 'show']);
            Route::post('/position', [CarteController::class, 'updatePosition']);
        });

        // ── Profil ───────────────────────────────────
        Route::prefix('profil')->group(function () {
            Route::get('/',           [ProfilController::class, 'show']);
            Route::put('/',           [ProfilController::class, 'update']);
            Route::post('/photo',     [ProfilController::class, 'updatePhoto']);
            Route::get('/parametres', [ParametresController::class, 'show']);
            Route::put('/parametres', [ParametresController::class, 'update']);
            Route::delete('/compte',  [ProfilController::class, 'deleteAccount']);
        });

        // ── Notifications ────────────────────────────
        Route::prefix('notifications')->group(function () {
            Route::get('/',            [NotificationController::class, 'index']);
            Route::post('/lire/{id}',  [NotificationController::class, 'marquerLu']);
            Route::post('/lire-tout',  [NotificationController::class, 'marquerToutLu']);
            Route::post('/fcm-token',  [NotificationController::class, 'saveFcmToken']);
        });

        // ════════════════════════════════════════════
        // ADMIN
        // ════════════════════════════════════════════
        Route::middleware('admin')->prefix('admin')->group(function () {
            Route::get('/dashboard',                     [DashboardController::class, 'index']);
            Route::get('/soumissions',                   [AdminRessourceController::class, 'soumissions']);
            Route::post('/soumissions/{id}/approuver',   [AdminRessourceController::class, 'approuver']);
            Route::post('/soumissions/{id}/rejeter',     [AdminRessourceController::class, 'rejeter']);
            Route::post('/annonces/{id}/deflaguer',      [AdminRessourceController::class, 'deflaguerAnnonce']);
        });
    });
});
