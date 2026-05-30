<?php

namespace App\Services\Annonces;

use App\Models\{Annonce, ConfirmationAnnonce, Notification, User};
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class AnnonceService
{
    /**
     * Créer une annonce.
     */
    public function creer(User $auteur, array $data): Annonce
    {
        return DB::transaction(function () use ($auteur, $data) {
            $annonce = Annonce::create([
                'auteur_id'      => $auteur->id,
                'faculte_id'     => $data['faculte_id'] ?? $auteur->faculte_id,
                'titre'          => $data['titre'],
                'contenu'        => $data['contenu'],
                'type'           => $data['type'] ?? 'info',
                'piece_jointe_url'=> $data['piece_jointe_url'] ?? null,
                'audience_large' => $data['audience_large'] ?? true,
                'is_published'   => true,
            ]);

            // Notifier les étudiants de la même faculté (asynchrone en prod → job)
            $this->notifierFaculte($annonce);

            return $annonce->load('auteur', 'faculte');
        });
    }

    /**
     * Confirmer ou retirer une confirmation d'annonce.
     */
    public function toggleConfirmation(Annonce $annonce, User $user): array
    {
        $existing = ConfirmationAnnonce::where('annonce_id', $annonce->id)
            ->where('user_id', $user->id)
            ->first();

        if ($existing) {
            $existing->delete();
            $annonce->decrement('nb_confirmations');
            return ['confirme' => false, 'nb_confirmations' => $annonce->fresh()->nb_confirmations];
        }

        ConfirmationAnnonce::create([
            'annonce_id' => $annonce->id,
            'user_id'    => $user->id,
        ]);
        $annonce->increment('nb_confirmations');

        return ['confirme' => true, 'nb_confirmations' => $annonce->fresh()->nb_confirmations];
    }

    /**
     * Signaler une annonce.
     */
    public function signaler(Annonce $annonce, User $user, string $raison): void
    {
        // Empêcher les signalements multiples
        if ($annonce->signalements()->where('user_id', $user->id)->exists()) {
            throw ValidationException::withMessages([
                'annonce' => 'Vous avez déjà signalé cette annonce.',
            ]);
        }

        $annonce->signalements()->create([
            'user_id' => $user->id,
            'raison'  => $raison,
        ]);

        // Auto-flaguer si 5+ signalements
        if ($annonce->signalements()->count() >= 5) {
            $annonce->update(['is_flagged' => true]);
        }
    }

    /**
     * Notifier les étudiants d'une faculté lors d'une nouvelle annonce.
     */
    private function notifierFaculte(Annonce $annonce): void
    {
        if (!$annonce->faculte_id) return;

        // En production, dispatcher un Job pour éviter de bloquer la requête
        // dispatch(new NotifierFaculteJob($annonce));

        // Pour l'instant : notification directe (limiter à 200 users max)
        User::where('faculte_id', $annonce->faculte_id)
            ->where('id', '!=', $annonce->auteur_id)
            ->select('id')
            ->limit(200)
            ->get()
            ->each(function ($user) use ($annonce) {
                Notification::envoyer(
                    $user->id,
                    $annonce->titre,
                    substr($annonce->contenu, 0, 120) . '...',
                    'annonce',
                    ['annonce_id' => $annonce->id, 'type' => $annonce->type]
                );
            });
    }
}
