<?php

namespace App\Http\Resources\Annonces;

use Illuminate\Http\Resources\Json\JsonResource;

class AnnonceResource extends JsonResource
{
    public function toArray($request): array
    {
        return [
            'id'                => $this->id,
            'titre'             => $this->titre,
            'contenu'           => $this->contenu,
            'type'              => $this->type?->value,
            'type_label'        => $this->type?->label(),
            'piece_jointe_url'  => $this->piece_jointe_url
                ? \Storage::disk('public')->url($this->piece_jointe_url)
                : null,
            'audience_large'    => $this->audience_large,
            'nb_confirmations'  => $this->nb_confirmations,
            'nb_commentaires'   => $this->nb_commentaires,
            'user_a_confirme'   => $this->user_a_confirme ?? false,
            'auteur'            => $this->whenLoaded('auteur', fn() => [
                'id'         => $this->auteur->id,
                'nom_complet'=> $this->auteur->nom_complet,
                'initiale'   => $this->auteur->initiale,
                'photo_url'  => $this->auteur->photo_url
                    ? \Storage::disk('public')->url($this->auteur->photo_url)
                    : null,
                'is_delegue' => $this->auteur->is_delegue,
                'faculte_id' => $this->auteur->faculte_id,
            ]),
            'faculte'           => $this->whenLoaded('faculte', fn() => [
                'id'  => $this->faculte->id,
                'nom' => $this->faculte->nom,
                'code'=> $this->faculte->code,
            ]),
            'premiers_confirmants' => $this->whenLoaded('confirmations', fn() =>
                $this->confirmations->take(3)->map(fn($c) => [
                    'initiale'  => $c->user->initiale,
                    'photo_url' => $c->user->photo_url
                        ? \Storage::disk('public')->url($c->user->photo_url)
                        : null,
                ])
            ),
            'publie_il_y_a'     => $this->created_at?->diffForHumans(),
            'created_at'        => $this->created_at?->toIso8601String(),
        ];
    }
}
