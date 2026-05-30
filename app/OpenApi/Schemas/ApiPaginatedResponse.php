<?php

namespace App\OpenApi\Schemas;

use OpenApi\Attributes as OA;

#[OA\Schema(schema: "ApiPaginatedResponse")]
class ApiPaginatedResponse
{
    #[OA\Property(property: "success", type: "boolean", example: true)]
    public bool $success;

    #[OA\Property(property: "message", type: "string", example: "Succès")]
    public string $message;

    #[OA\Property(property: "data", type: "array", items: new OA\Items(type: "object"))]
    public array $data;

    #[OA\Property(property: "pagination", ref: "#/components/schemas/Pagination")]
    public object $pagination;
}
