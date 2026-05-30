<?php

namespace App\Http\Resources\Covoiturage;

use Illuminate\Http\Resources\Json\JsonResource;

class TrajetResource extends JsonResource
{
    public function toArray($request): array
    {
        return [
            'id'                    => $this->id,
            'point_depart'          => $this->point_depart,
            'destination'           => $this->destination,
            'depart_lat'            => $this->depart_lat,
            'depart_lng'            => $this->depart_lng,
            'dest_lat'              => $this->dest_lat,
            'dest_lng'              => $this->dest_lng,
            'date_depart'           => $this->date_depart?->toIso8601String(),
            'date_depart_formatted' => $this->date_depart?->format('d/m/Y'),
            'heure_depart'          => $this->date_depart?->format('H:i'),
            'heure_arrivee_estimee' => $this->heure_arrivee_estimee,
            'places_totales'        => $this->places_totales,
            'places_disponibles'    => $this->places_disponibles,
            'prix_fcfa'             => $this->prix_fcfa,
            'prix_formate'          => number_format($this->prix_fcfa, 0, ',', ' ') . ' FCFA',
            'type_vehicule'         => $this->type_vehicule,
            'description_vehicule'  => $this->description_vehicule,
            'statut'                => $this->statut?->value,
            'statut_label'          => $this->statut?->label(),
            'est_complet'           => $this->estComplet(),
            'recurrent'             => $this->recurrent,
            'jours_recurrence'      => $this->jours_recurrence,
            'conducteur'            => $this->whenLoaded('conducteur', fn() => [
                'id'                 => $this->conducteur->id,
                'nom_complet'        => $this->conducteur->nom_complet,
                'initiale'           => $this->conducteur->initiale,
                'photo_url'          => $this->conducteur->photo_url
                    ? \Storage::disk('public')->url($this->conducteur->photo_url)
                    : null,
                'note_moyenne'       => $this->conducteur->note_moyenne,
                'nombre_evaluations' => $this->conducteur->nombre_evaluations,
                'is_delegue'         => $this->conducteur->is_delegue,
                'quartier'           => $this->conducteur->quartier,
                'faculte_id'         => $this->conducteur->faculte_id,
            ]),
            'reservations_actives'  => $this->whenLoaded('reservationsActives', fn() =>
                $this->reservationsActives->map(fn($r) => [
                    'id'      => $r->id,
                    'passager' => [
                        'id'       => $r->passager->id,
                        'initiale' => $r->passager->initiale,
                        'photo_url'=> $r->passager->photo_url
                            ? \Storage::disk('public')->url($r->passager->photo_url)
                            : null,
                    ],
                ])
            ),
            'nb_reservations'       => $this->whenCounted('reservationsActives'),
            'created_at'            => $this->created_at?->toIso8601String(),
        ];
    }
}
