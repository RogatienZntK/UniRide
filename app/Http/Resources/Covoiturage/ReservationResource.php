<?php

namespace App\Http\Resources\Covoiturage;

use Illuminate\Http\Resources\Json\JsonResource;

class ReservationResource extends JsonResource
{
    public function toArray($request): array
    {
        return [
            'id'               => $this->id,
            'statut'           => $this->statut?->value,
            'places_reservees' => $this->places_reservees,
            'montant_fcfa'     => $this->montant_fcfa,
            'montant_formate'  => number_format($this->montant_fcfa, 0, ',', ' ') . ' FCFA',
            'mode_paiement'    => $this->mode_paiement,
            'confirme_at'      => $this->confirme_at?->toIso8601String(),
            'annule_at'        => $this->annule_at?->toIso8601String(),
            'raison_annulation'=> $this->raison_annulation,
            'peut_etre_annulee'=> $this->peutEtreAnnulee(),
            'trajet'           => $this->whenLoaded('trajet', fn() => new TrajetResource($this->trajet)),
            'passager'         => $this->whenLoaded('passager', fn() => [
                'id'        => $this->passager->id,
                'nom_complet'=> $this->passager->nom_complet,
                'initiale'  => $this->passager->initiale,
                'photo_url' => $this->passager->photo_url
                    ? \Storage::disk('public')->url($this->passager->photo_url)
                    : null,
                'telephone' => $this->passager->telephone,
                'note_moyenne' => $this->passager->note_moyenne,
            ]),
            'created_at'       => $this->created_at?->diffForHumans(),
        ];
    }
}
