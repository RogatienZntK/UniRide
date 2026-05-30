<?php

namespace App\Http\Controllers\API\Etudiants;

use App\Http\Controllers\Controller;
use App\Http\Resources\Profil\EtudiantResource;
use App\Models\User;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class CarteController extends Controller
{
    use ApiResponseTrait;

    /**
     * GET /api/v1/etudiants/carte
     * Étudiants avec localisation pour la carte interactive.
     */
    public function index(Request $request)
    {
        $request->validate([
            'lat'   => 'required|numeric',
            'lng'   => 'required|numeric',
            'rayon' => 'nullable|numeric|max:50',
        ]);

        $rayon = $request->rayon ?? 15;
        $lat   = $request->lat;
        $lng   = $request->lng;

        $etudiants = User::select([
                'id', 'prenom', 'nom', 'photo_url',
                'latitude', 'longitude', 'faculte_id',
                'niveau', 'quartier', 'has_moto', 'is_online',
            ])
            ->with('faculte:id,nom,code')
            ->public()
            ->where('localisation_temps_reel', true)
            ->whereNotNull('latitude')
            ->whereNotNull('longitude')
            ->whereRaw(
                '(6371 * acos(cos(radians(?)) * cos(radians(latitude))
                * cos(radians(longitude) - radians(?))
                + sin(radians(?)) * sin(radians(latitude)))) < ?',
                [$lat, $lng, $lat, $rayon]
            )
            // Optionnel : filtrer par faculté
            ->when($request->filled('faculte_id'), fn($q) => $q->where('faculte_id', $request->faculte_id))
            ->when($request->filled('has_moto'), fn($q) => $q->where('has_moto', true))
            ->limit(50)
            ->get()
            ->map(function ($user) use ($lat, $lng) {
                $user->distance_km = round($user->distanceKm($lat, $lng), 2);
                return $user;
            })
            ->sortBy('distance_km')
            ->values();

        return $this->success($etudiants);
    }

    /**
     * POST /api/v1/etudiants/position
     * Mettre à jour la position GPS de l'utilisateur.
     */
    public function updatePosition(Request $request)
    {
        $request->validate([
            'latitude'  => 'required|numeric|between:-90,90',
            'longitude' => 'required|numeric|between:-180,180',
        ]);

        $user = $request->user();

        if (!$user->localisation_temps_reel) {
            return $this->error('Localisation en temps réel désactivée dans vos paramètres.', 403);
        }

        $user->update([
            'latitude'     => $request->latitude,
            'longitude'    => $request->longitude,
            'is_online'    => true,
            'last_seen_at' => now(),
        ]);

        return $this->success(null, 'Position mise à jour.');
    }
}
