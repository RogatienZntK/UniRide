<?php

namespace App\OpenApi\Schemas;

use OpenApi\Attributes as OA;

#[OA\Schema(schema: "Auteur")]
class AuteurSchema
{
    #[OA\Property(property: "id", type: "integer", example: 1)]
    public int $id;

    #[OA\Property(property: "nom_complet", type: "string", example: "Jean Dupont")]
    public string $nom_complet;

    #[OA\Property(property: "initiale", type: "string", example: "J")]
    public string $initiale;

    #[OA\Property(property: "photo_url", type: "string", nullable: true, example: "https://storage.example.com/photos/abc.jpg")]
    public ?string $photo_url;

    #[OA\Property(property: "is_delegue", type: "boolean", example: false)]
    public bool $is_delegue;

    #[OA\Property(property: "faculte_id", type: "integer", example: 1)]
    public int $faculte_id;
}
