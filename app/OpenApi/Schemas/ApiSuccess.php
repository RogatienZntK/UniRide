<?php

namespace App\OpenApi\Schemas;

use OpenApi\Attributes as OA;

#[OA\Schema(schema: "ApiSuccess")]
class ApiSuccess
{
    #[OA\Property(property: "success", type: "boolean", example: true)]
    public bool $success;

    #[OA\Property(property: "message", type: "string", example: "Succès")]
    public string $message;

    #[OA\Property(property: "data", nullable: true)]
    public mixed $data;
}
