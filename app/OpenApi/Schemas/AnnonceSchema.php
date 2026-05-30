<?php

namespace App\OpenApi\Schemas;

use OpenApi\Attributes as OA;

#[OA\Schema(schema: "Annonce")]
class AnnonceSchema
{
    #[OA\Property(property: "id", type: "integer", example: 1)]
    public int $id;

    #[OA\Property(property: "titre", type: "string", example: "Vente de livres L1")]
    public string $titre;

    #[OA\Property(property: "contenu", type: "string", example: "Je vends mes livres de L1...")]
    public string $contenu;

    #[OA\Property(property: "type", type: "string", example: "vente", enum: ["vente", "achat", "evenement", "info", "travail", "autre"])]
    public string $type;

    #[OA\Property(property: "type_label", type: "string", example: "Vente")]
    public string $type_label;

    #[OA\Property(property: "piece_jointe_url", type: "string", nullable: true, example: "https://storage.example.com/annonces/fichier.pdf")]
    public ?string $piece_jointe_url;

    #[OA\Property(property: "audience_large", type: "boolean", example: false)]
    public bool $audience_large;

    #[OA\Property(property: "nb_confirmations", type: "integer", example: 5)]
    public int $nb_confirmations;

    #[OA\Property(property: "nb_commentaires", type: "integer", example: 3)]
    public int $nb_commentaires;

    #[OA\Property(property: "user_a_confirme", type: "boolean", example: true)]
    public bool $user_a_confirme;

    #[OA\Property(property: "auteur", ref: "#/components/schemas/Auteur")]
    public object $auteur;

    #[OA\Property(property: "faculte", ref: "#/components/schemas/Faculte")]
    public object $faculte;

    #[OA\Property(property: "premiers_confirmants", type: "array", items: new OA\Items(properties: [
        new OA\Property(property: "initiale", type: "string", example: "M"),
        new OA\Property(property: "photo_url", type: "string", nullable: true, example: null),
    ]))]
    public array $premiers_confirmants;

    #[OA\Property(property: "publie_il_y_a", type: "string", example: "il y a 2 heures")]
    public string $publie_il_y_a;

    #[OA\Property(property: "created_at", type: "string", format: "date-time", example: "2026-05-30T20:00:00Z")]
    public string $created_at;
}
