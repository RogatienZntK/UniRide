<?php

namespace App\OpenApi\Schemas;

use OpenApi\Attributes as OA;

#[OA\Schema(schema: "ApiError")]
class ApiError
{
    #[OA\Property(property: "success", type: "boolean", example: false)]
    public bool $success;

    #[OA\Property(property: "message", type: "string", example: "Erreur")]
    public string $message;

    #[OA\Property(property: "errors", nullable: true)]
    public mixed $errors;
}
