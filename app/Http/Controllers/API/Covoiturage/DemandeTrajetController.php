<?php

namespace App\Http\Controllers\API\Covoiturage;

use App\Http\Controllers\Controller;
use App\Http\Requests\Covoiturage\StoreDemandeRequest;
use App\Models\DemandeTrajet;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class DemandeTrajetController extends Controller
{
    use ApiResponseTrait;

    /**
     * GET /api/v1/demandes
     */
    public function index(Request $request)
    {
        $demandes = DemandeTrajet::with('user:id,prenom,nom,photo_url,faculte_id,niveau')
            ->actives()
            ->orderByDesc('created_at')
            ->paginate(15);

        return $this->paginated($demandes);
    }

    /**
     * POST /api/v1/demandes
     */
    public function store(StoreDemandeRequest $request)
    {
        // Désactiver les anciennes demandes similaires du même user
        DemandeTrajet::where('user_id', $request->user()->id)
            ->where('destination', $request->destination)
            ->update(['active' => false]);

        $demande = DemandeTrajet::create(array_merge(
            $request->validated(),
            ['user_id' => $request->user()->id, 'active' => true]
        ));

        // Chercher des demandes similaires à retourner au client
        $similaires = DemandeTrajet::similaires(
            $request->point_depart,
            $request->destination
        )->where('user_id', '!=', $request->user()->id);

        return $this->created([
            'demande'    => $demande->load('user:id,prenom,nom,photo_url'),
            'similaires' => $similaires,
        ], 'Demande publiée. Vous serez alerté dès qu\'un conducteur propose ce trajet.');
    }

    /**
     * GET /api/v1/demandes/{id}
     */
    public function show(int $id)
    {
        $demande = DemandeTrajet::with('user:id,prenom,nom,photo_url,faculte_id,niveau,quartier')
            ->findOrFail($id);
        return $this->success($demande);
    }

    /**
     * DELETE /api/v1/demandes/{id}
     */
    public function destroy(int $id, Request $request)
    {
        $demande = DemandeTrajet::findOrFail($id);

        if ($demande->user_id !== $request->user()->id) {
            return $this->forbidden();
        }

        $demande->update(['active' => false]);

        return $this->success(null, 'Demande retirée.');
    }
}
