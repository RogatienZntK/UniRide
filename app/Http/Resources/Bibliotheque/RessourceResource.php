<?php

namespace App\Http\Resources\Bibliotheque;

use Illuminate\Http\Resources\Json\JsonResource;

class RessourceResource extends JsonResource
{
    public function toArray($request): array
    {
        return [
            'id'                 => $this->id,
            'titre'              => $this->titre,
            'matiere'            => $this->matiere,
            'niveau'             => $this->niveau,
            'drive_url'          => $this->drive_url,
            'type_fichier'       => $this->type_fichier,
            'type_fichier_upper' => strtoupper($this->type_fichier),
            'tags'               => $this->tags ?? [],
            'description'        => $this->description,
            'nb_telechargements' => $this->nb_telechargements,
            'faculte'            => $this->whenLoaded('faculte', fn() => [
                'id'  => $this->faculte->id,
                'nom' => $this->faculte->nom,
                'code'=> $this->faculte->code,
            ]),
            'soumetteur'         => $this->whenLoaded('soumetteur', fn() => [
                'id'        => $this->soumetteur->id,
                'nom_complet'=> $this->soumetteur->nom_complet,
            ]),
            'ajoutee_il_y_a'     => $this->created_at?->diffForHumans(),
            'created_at'         => $this->created_at?->toIso8601String(),
        ];
    }
}
