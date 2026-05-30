<?php

namespace App\OpenApi\Schemas;

use OpenApi\Attributes as OA;

#[OA\Schema(schema: "Faculte")]
class FaculteSchema
{
    #[OA\Property(property: "id", type: "integer", example: 1)]
    public int $id;

    #[OA\Property(property: "nom", type: "string", example: "Faculté des Sciences")]
    public string $nom;

    #[OA\Property(property: "code", type: "string", example: "FS")]
    public string $code;
}
