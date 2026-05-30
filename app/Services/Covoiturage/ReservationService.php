<?php

namespace App\Services\Covoiturage;

use App\Models\{Reservation, Trajet, User, Notification};
use App\Enums\{StatutReservation, StatutTrajet};
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

class ReservationService
{
    /**
     * Réserver une place sur un trajet.
     */
    public function reserver(User $passager, Trajet $trajet, int $places = 1): Reservation
    {
        return DB::transaction(function () use ($passager, $trajet, $places) {
            // Vérifications métier
            if ($trajet->conducteur_id === $passager->id) {
                throw ValidationException::withMessages([
                    'trajet' => 'Vous ne pouvez pas réserver votre propre trajet.',
                ]);
            }

            if ($trajet->statut !== StatutTrajet::ACTIF) {
                throw ValidationException::withMessages([
                    'trajet' => 'Ce trajet n\'est plus disponible.',
                ]);
            }

            if ($trajet->places_disponibles < $places) {
                throw ValidationException::withMessages([
                    'places' => "Seulement {$trajet->places_disponibles} place(s) disponible(s).",
                ]);
            }

            $dejaReserve = Reservation::where('trajet_id', $trajet->id)
                ->where('passager_id', $passager->id)
                ->whereNotIn('statut', [StatutReservation::ANNULEE])
                ->exists();

            if ($dejaReserve) {
                throw ValidationException::withMessages([
                    'trajet' => 'Vous avez déjà une réservation active sur ce trajet.',
                ]);
            }

            // Créer la réservation
            $reservation = Reservation::create([
                'trajet_id'        => $trajet->id,
                'passager_id'      => $passager->id,
                'statut'           => StatutReservation::EN_ATTENTE,
                'places_reservees' => $places,
                'montant_fcfa'     => $trajet->prix_fcfa * $places,
                'mode_paiement'    => 'cash',
            ]);

            // Décrémenter les places du trajet
            $trajet->reserverPlaces($places);

            // Notifier le conducteur
            Notification::envoyer(
                $trajet->conducteur_id,
                'Nouvelle réservation',
                "{$passager->nom_complet} a réservé {$places} place(s) sur votre trajet vers {$trajet->destination}.",
                'nouvelle_reservation',
                ['reservation_id' => $reservation->id, 'trajet_id' => $trajet->id]
            );

            return $reservation->load(['trajet.conducteur', 'passager']);
        });
    }

    /**
     * Confirmer une réservation (par le conducteur).
     */
    public function confirmer(Reservation $reservation, User $conducteur): Reservation
    {
        if ($reservation->trajet->conducteur_id !== $conducteur->id) {
            throw ValidationException::withMessages([
                'reservation' => 'Vous n\'êtes pas autorisé à confirmer cette réservation.',
            ]);
        }

        $reservation->update([
            'statut'      => StatutReservation::CONFIRMEE,
            'confirme_at' => now(),
        ]);

        Notification::envoyer(
            $reservation->passager_id,
            'Réservation confirmée ✓',
            "Votre trajet vers {$reservation->trajet->destination} est confirmé. Départ à {$reservation->trajet->date_depart->format('H:i')}.",
            'reservation_confirmee',
            ['reservation_id' => $reservation->id]
        );

        return $reservation->fresh();
    }

    /**
     * Annuler une réservation.
     */
    public function annuler(Reservation $reservation, User $user, string $raison = ''): Reservation
    {
        if ($reservation->passager_id !== $user->id && $reservation->trajet->conducteur_id !== $user->id) {
            throw ValidationException::withMessages([
                'reservation' => 'Non autorisé.',
            ]);
        }

        if (!$reservation->peutEtreAnnulee()) {
            throw ValidationException::withMessages([
                'reservation' => 'Cette réservation ne peut plus être annulée.',
            ]);
        }

        DB::transaction(function () use ($reservation, $user, $raison) {
            $reservation->update([
                'statut'           => StatutReservation::ANNULEE,
                'annule_at'        => now(),
                'raison_annulation'=> $raison,
            ]);

            // Remettre les places disponibles
            $reservation->trajet->libererPlaces($reservation->places_reservees);

            // Notifier l'autre partie
            $destinataireId = $reservation->passager_id === $user->id
                ? $reservation->trajet->conducteur_id
                : $reservation->passager_id;

            Notification::envoyer(
                $destinataireId,
                'Réservation annulée',
                "La réservation pour le trajet vers {$reservation->trajet->destination} a été annulée.",
                'reservation_annulee',
                ['reservation_id' => $reservation->id]
            );
        });

        return $reservation->fresh();
    }
}
