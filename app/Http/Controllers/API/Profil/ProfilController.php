<?php

namespace App\Http\Controllers\API\Profil;

use App\Http\Controllers\Controller;
use App\Http\Requests\Profil\UpdateProfilRequest;
use App\Http\Resources\Auth\UserResource;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class ProfilController extends Controller
{
    use ApiResponseTrait;

    /**
     * GET /api/v1/profil
     */
    public function show(Request $request)
    {
        $user = $request->user()->load([
            'faculte:id,nom,code',
            'universite:id,nom,code',
            'evaluationsRecues' => fn($q) => $q->with('evaluateur:id,prenom,nom,photo_url')->latest()->take(5),
            'trajets' => fn($q) => $q->orderByDesc('date_depart')->take(5),
            'reservations' => fn($q) => $q->with('trajet')->orderByDesc('created_at')->take(5),
        ]);

        $stats = [
            'nb_trajets_conducteur' => $user->trajets()->count(),
            'nb_trajets_passager'   => $user->reservations()->where('statut', 'terminee')->count(),
            'note_moyenne'          => $user->note_moyenne,
            'nb_evaluations'        => $user->nombre_evaluations,
        ];

        return $this->success([
            'user'  => new UserResource($user),
            'stats' => $stats,
        ]);
    }

    /**
     * PUT /api/v1/profil
     */
    public function update(UpdateProfilRequest $request)
    {
        $user = $request->user();
        $user->update($request->validated());

        return $this->success(
            new UserResource($user->fresh('faculte', 'universite')),
            'Profil mis à jour.'
        );
    }

    /**
     * POST /api/v1/profil/photo
     */
    public function updatePhoto(Request $request)
    {
        $request->validate([
            'photo' => 'required|image|mimes:jpg,jpeg,png,webp|max:5120',
        ]);

        $user = $request->user();

        if ($user->photo_url) {
            Storage::disk('public')->delete($user->photo_url);
        }

        $path = $request->file('photo')->store('photos/profil', 'public');
        $user->update(['photo_url' => $path]);

        return $this->success([
            'photo_url'      => $path,
            'photo_url_full' => Storage::disk('public')->url($path),
        ], 'Photo de profil mise à jour.');
    }

    /**
     * DELETE /api/v1/profil/compte
     * Suppression de compte (soft delete).
     */
    public function deleteAccount(Request $request)
    {
        $request->validate([
            'confirmation' => 'required|in:SUPPRIMER',
        ]);

        $user = $request->user();
        $user->tokens()->delete();
        $user->delete(); // SoftDelete

        return $this->success(null, 'Compte supprimé. Nous espérons vous revoir bientôt.');
    }
}
