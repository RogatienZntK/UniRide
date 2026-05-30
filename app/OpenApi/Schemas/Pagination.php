<?php

namespace App\OpenApi\Schemas;

use OpenApi\Attributes as OA;

#[OA\Schema(schema: "Pagination")]
class Pagination
{
    #[OA\Property(property: "total", type: "integer", example: 50)]
    public int $total;

    #[OA\Property(property: "per_page", type: "integer", example: 20)]
    public int $per_page;

    #[OA\Property(property: "current_page", type: "integer", example: 1)]
    public int $current_page;

    #[OA\Property(property: "last_page", type: "integer", example: 3)]
    public int $last_page;

    #[OA\Property(property: "has_more", type: "boolean", example: true)]
    public bool $has_more;
}
