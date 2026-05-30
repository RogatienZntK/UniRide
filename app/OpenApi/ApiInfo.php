<?php

namespace App\OpenApi;

use OpenApi\Attributes as OA;

#[OA\Info(
    title: "UniRide API",
    version: "1.0.0",
    description: "Documentation de l'API UniRide"
)]
#[OA\Server(
    url: "http://127.0.0.1:8000",
    description: "Serveur local"
)]
#[OA\SecurityScheme(
    securityScheme: "bearerAuth",
    type: "http",
    scheme: "bearer",
    bearerFormat: "JWT",
    description: "Entrez votre token Sanctum"
)]
class ApiInfo
{
}