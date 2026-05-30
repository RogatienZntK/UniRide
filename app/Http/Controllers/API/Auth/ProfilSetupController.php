<?php

namespace App\Http\Controllers\API\Auth;

use App\Http\Controllers\Controller;
use App\Http\Requests\Auth\SetupStep1Request;
use App\Http\Requests\Auth\SetupStep2Request;
use App\Http\Resources\Auth\UserResource;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class ProfilSetupController extends Controller
{
    use ApiResponseTrait;

    /**
     * POST /api/v1/setup/step1
     * Prénom, nom, photo.
     */
    public function step1(SetupStep1Request $request)
    {
        $user = $request->user();
        $data = ['prenom' => $request->prenom, 'nom' => $request->nom];

        if ($request->hasFile('photo')) {
            // Supprimer l'ancienne photo si elle existe
            if ($user->photo_url) {
                Storage::disk('public')->delete($user->photo_url);
            }
            $path = $request->file('photo')->store('photos/profil', 'public');
            $data['photo_url'] = $path;
        }

        $user->update($data);

        return $this->success(new UserResource($user->fresh()), 'Étape 1 enregistrée.');
    }

    /**
     * POST /api/v1/setup/step2
     * Infos académiques + préférences.
     */
    public function step2(SetupStep2Request $request)
    {
        $user = $request->user();

        $user->update([
            'universite_id' => $request->universite_id,
            'faculte_id'    => $request->faculte_id,
            'niveau'        => $request->niveau,
            'filiere'       => $request->filiere,
            'quartier'      => $request->quartier,
            'has_moto'      => $request->boolean('has_moto'),
            'bio'           => $request->bio,
            'profil_complete'=> true,
        ]);

        return $this->success(
            new UserResource($user->load('faculte', 'universite')),
            'Profil complété avec succès.'
        );
    }
}
