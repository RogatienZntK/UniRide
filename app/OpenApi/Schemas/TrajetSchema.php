<?php

namespace App\OpenApi\Schemas;

use OpenApi\Attributes as OA;

#[OA\Schema(schema: "Trajet")]
class TrajetSchema
{
    #[OA\Property(property: "id", type: "integer", example: 1)]
    public int $id;

    #[OA\Property(property: "point_depart", type: "string", example: "Campus Université")]
    public string $point_depart;

    #[OA\Property(property: "depart_lat", type: "number", format: "float", example: 12.3714278)]
    public float $depart_lat;

    #[OA\Property(property: "depart_lng", type: "number", format: "float", example: -1.5196600)]
    public float $depart_lng;

    #[OA\Property(property: "destination", type: "string", example: "Gare routière")]
    public string $destination;

    #[OA\Property(property: "dest_lat", type: "number", format: "float", example: 12.3688889)]
    public float $dest_lat;

    #[OA\Property(property: "dest_lng", type: "number", format: "float", example: -1.5208333)]
    public float $dest_lng;

    #[OA\Property(property: "date_depart", type: "string", format: "date-time", example: "2026-06-01T08:00:00Z")]
    public string $date_depart;

    #[OA\Property(property: "places_disponibles", type: "integer", example: 3)]
    public int $places_disponibles;

    #[OA\Property(property: "prix_fcfa", type: "integer", example: 500)]
    public int $prix_fcfa;

    #[OA\Property(property: "type_vehicule", type: "string", example: "Berline")]
    public string $type_vehicule;

    #[OA\Property(property: "statut", type: "string", example: "actif", enum: ["actif", "complet", "annule", "termine"])]
    public string $statut;

    #[OA\Property(property: "conducteur", ref: "#/components/schemas/Auteur")]
    public object $conducteur;
}
