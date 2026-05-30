<?php

namespace App\Http\Controllers\API\Auth;

use App\Http\Controllers\Controller;
use App\Http\Resources\Auth\UserResource;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use OpenApi\Attributes as OA;

class AuthController extends Controller
{
    use ApiResponseTrait;

    #[OA\Get(
        path: "/api/v1/auth/me",
        summary: "Récupérer l'utilisateur connecté",
        security: [["bearerAuth" => []]],
        tags: ["Authentification"],
        responses: [
            new OA\Response(response: 200, description: "Utilisateur récupéré"),
            new OA\Response(response: 401, description: "Non authentifié"),
        ]
    )]
    public function me(Request $request)
    {
        $user = $request->user()->load('faculte', 'universite');
        return $this->success(new UserResource($user));
    }

    #[OA\Post(
        path: "/api/v1/auth/logout",
        summary: "Déconnexion",
        security: [["bearerAuth" => []]],
        tags: ["Authentification"],
        responses: [
            new OA\Response(response: 200, description: "Déconnexion réussie"),
            new OA\Response(response: 401, description: "Non authentifié"),
        ]
    )]
    public function logout(Request $request)
    {
        $request->user()->update([
            'is_online'  => false,
            'last_seen_at'=> now(),
        ]);

        $request->user()->currentAccessToken()->delete();

        return $this->success(null, 'Déconnexion réussie.');
    }
}
