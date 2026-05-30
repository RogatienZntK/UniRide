<?php

namespace App\Services\Covoiturage;

use App\Models\{Trajet, User, Notification};
use App\Enums\StatutTrajet;
use Illuminate\Support\Facades\DB;

class TrajetService
{
    /**
     * Créer un nouveau trajet avec validation métier.
     */
    public function creer(User $conducteur, array $data): Trajet
    {
        return DB::transaction(function () use ($conducteur, $data) {
            $trajet = Trajet::create([
                'conducteur_id'         => $conducteur->id,
                'point_depart'          => $data['point_depart'],
                'depart_lat'            => $data['depart_lat'] ?? null,
                'depart_lng'            => $data['depart_lng'] ?? null,
                'destination'           => $data['destination'],
                'dest_lat'              => $data['dest_lat'] ?? null,
                'dest_lng'              => $data['dest_lng'] ?? null,
                'date_depart'           => $data['date_depart'],
                'heure_arrivee_estimee' => $data['heure_arrivee_estimee'] ?? null,
                'places_totales'        => $data['places_totales'],
                'places_disponibles'    => $data['places_totales'],
                'prix_fcfa'             => $data['prix_fcfa'],
                'type_vehicule'         => $data['type_vehicule'] ?? 'voiture',
                'description_vehicule'  => $data['description_vehicule'] ?? null,
                'recurrent'             => $data['recurrent'] ?? false,
                'jours_recurrence'      => $data['jours_recurrence'] ?? null,
                'statut'                => StatutTrajet::ACTIF,
            ]);

            // Incrémenter le compteur de trajets du conducteur
            $conducteur->increment('nombre_trajets');

            return $trajet->load('conducteur');
        });
    }

    /**
     * Annuler un trajet et notifier les passagers.
     */
    public function annuler(Trajet $trajet, string $raison = ''): void
    {
        DB::transaction(function () use ($trajet, $raison) {
            // Notifier tous les passagers avec réservation active
            $trajet->reservationsActives()
                ->with('passager')
                ->get()
                ->each(function ($reservation) use ($trajet, $raison) {
                    $reservation->update([
                        'statut'           => 'annulee',
                        'annule_at'        => now(),
                        'raison_annulation'=> $raison ?: 'Trajet annulé par le conducteur.',
                    ]);

                    Notification::envoyer(
                        $reservation->passager_id,
                        'Trajet annulé',
                        "Votre trajet {$trajet->point_depart} → {$trajet->destination} a été annulé.",
                        'trajet_annule',
                        ['trajet_id' => $trajet->id]
                    );
                });

            $trajet->update(['statut' => StatutTrajet::ANNULE]);
        });
    }

    /**
     * Lister les trajets disponibles avec filtres.
     */
    public function lister(array $filtres = [])
    {
        $query = Trajet::with([
                'conducteur:id,prenom,nom,photo_url,note_moyenne,nombre_evaluations,is_delegue',
            ])
            ->actifs()
            ->orderBy('date_depart');

        if (!empty($filtres['faculte_id'])) {
            $query->whereHas('conducteur', fn($q) => $q->where('faculte_id', $filtres['faculte_id']));
        }

        if (!empty($filtres['type_vehicule'])) {
            $query->where('type_vehicule', $filtres['type_vehicule']);
        }

        if (!empty($filtres['lat']) && !empty($filtres['lng'])) {
            $query->proches($filtres['lat'], $filtres['lng'], $filtres['rayon'] ?? 10);
        }

        if (!empty($filtres['date'])) {
            $query->whereDate('date_depart', $filtres['date']);
        }

        if (!empty($filtres['places'])) {
            $query->avecPlaces($filtres['places']);
        }

        return $query->paginate($filtres['per_page'] ?? 15);
    }

    /**
     * Trajets proches géographiquement.
     */
    public function proches(float $lat, float $lng, float $rayonKm = 10)
    {
        return Trajet::with('conducteur:id,prenom,nom,photo_url,note_moyenne')
            ->actifs()
            ->proches($lat, $lng, $rayonKm)
            ->orderBy('date_depart')
            ->take(10)
            ->get();
    }
}
