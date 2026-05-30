<?php

namespace App\Http\Controllers\API\Profil;

use App\Http\Controllers\Controller;
use App\Http\Requests\Profil\UpdateParametresRequest;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class ParametresController extends Controller
{
    use ApiResponseTrait;

    /**
     * GET /api/v1/profil/parametres
     */
    public function show(Request $request)
    {
        $user = $request->user();

        return $this->success([
            'profil_public'           => $user->profil_public,
            'localisation_temps_reel' => $user->localisation_temps_reel,
            'has_moto'                => $user->has_moto,
        ]);
    }

    /**
     * PUT /api/v1/profil/parametres
     */
    public function update(UpdateParametresRequest $request)
    {
        $user = $request->user();

        $user->update($request->only([
            'profil_public',
            'localisation_temps_reel',
            'has_moto',
        ]));

        return $this->success(null, 'Paramètres mis à jour.');
    }
}
