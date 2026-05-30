<?php

namespace App\Http\Resources\Profil;

use Illuminate\Http\Resources\Json\JsonResource;
use Illuminate\Support\Facades\Storage;

class EtudiantResource extends JsonResource
{
    public function toArray($request): array
    {
        return [
            'id'               => $this->id,
            'prenom'           => $this->prenom,
            'nom'              => $this->nom,
            'nom_complet'      => $this->nom_complet,
            'initiale'         => $this->initiale,
            'photo_url'        => $this->photo_url
                ? Storage::disk('public')->url($this->photo_url)
                : null,
            'faculte'          => $this->whenLoaded('faculte', fn() => [
                'id'  => $this->faculte->id,
                'nom' => $this->faculte->nom,
                'code'=> $this->faculte->code,
            ]),
            'niveau'           => $this->niveau,
            'filiere'          => $this->filiere,
            'quartier'         => $this->quartier,
            'has_moto'         => $this->has_moto,
            'bio'              => $this->bio,
            'is_online'        => $this->is_online,
            'is_delegue'       => $this->is_delegue,
            'note_moyenne'     => $this->note_moyenne,
            'nombre_evaluations'=> $this->nombre_evaluations,
            'latitude'         => $this->when(
                $this->localisation_temps_reel && $this->is_online,
                $this->latitude
            ),
            'longitude'        => $this->when(
                $this->localisation_temps_reel && $this->is_online,
                $this->longitude
            ),
            'distance_km'      => $this->distance_km ?? null,
            'last_seen_at'     => $this->last_seen_at?->diffForHumans(),
        ];
    }
}
