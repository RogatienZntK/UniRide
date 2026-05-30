<?php

namespace App\Http\Resources\Auth;

use Illuminate\Http\Resources\Json\JsonResource;
use Illuminate\Support\Facades\Storage;

class UserResource extends JsonResource
{
    public function toArray($request): array
    {
        return [
            'id'                      => $this->id,
            'prenom'                  => $this->prenom,
            'nom'                     => $this->nom,
            'nom_complet'             => $this->nom_complet,
            'initiale'                => $this->initiale,
            'telephone'               => $this->telephone,
            'photo_url'               => $this->photo_url
                ? Storage::disk('public')->url($this->photo_url)
                : null,
            'universite'              => $this->whenLoaded('universite', fn() => [
                'id'  => $this->universite->id,
                'nom' => $this->universite->nom,
                'code'=> $this->universite->code,
            ]),
            'faculte'                 => $this->whenLoaded('faculte', fn() => [
                'id'  => $this->faculte->id,
                'nom' => $this->faculte->nom,
                'code'=> $this->faculte->code,
            ]),
            'niveau'                  => $this->niveau,
            'filiere'                 => $this->filiere,
            'quartier'                => $this->quartier,
            'has_moto'                => $this->has_moto,
            'bio'                     => $this->bio,
            'note_moyenne'            => $this->note_moyenne,
            'nombre_evaluations'      => $this->nombre_evaluations,
            'nombre_trajets'          => $this->nombre_trajets,
            'is_online'               => $this->is_online,
            'is_delegue'              => $this->is_delegue,
            'profil_complete'         => $this->profil_complete,
            'profil_public'           => $this->profil_public,
            'localisation_temps_reel' => $this->localisation_temps_reel,
            'last_seen_at'            => $this->last_seen_at?->diffForHumans(),
            'membre_depuis'           => $this->created_at->format('M Y'),
        ];
    }
}
