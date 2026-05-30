<?php

namespace App\Http\Controllers\API\Bibliotheque;

use App\Http\Controllers\Controller;
use App\Http\Requests\Bibliotheque\SoumissionRequest;
use App\Models\SoumissionRessource;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class SoumissionController extends Controller
{
    use ApiResponseTrait;

    /**
     * POST /api/v1/ressources/soumettre
     * Soumettre un lien Drive pour validation admin.
     */
    public function store(SoumissionRequest $request)
    {
        // Vérifier si une soumission similaire n'existe pas déjà
        $existante = SoumissionRessource::where('drive_url', $request->drive_url)
            ->where('statut', 'en_attente')
            ->exists();

        if ($existante) {
            return $this->error('Ce lien Drive est déjà en attente de validation.', 422);
        }

        $soumission = SoumissionRessource::create([
            'user_id'    => $request->user()->id,
            'faculte_id' => $request->faculte_id ?? $request->user()->faculte_id,
            'titre'      => $request->titre,
            'matiere'    => $request->matiere,
            'niveau'     => $request->niveau,
            'drive_url'  => $request->drive_url,
            'statut'     => 'en_attente',
        ]);

        return $this->created(
            $soumission,
            'Ressource soumise avec succès. Elle sera validée par un administrateur.'
        );
    }

    /**
     * GET /api/v1/ressources/mes-soumissions
     */
    public function mesSoumissions(Request $request)
    {
        $soumissions = SoumissionRessource::where('user_id', $request->user()->id)
            ->orderByDesc('created_at')
            ->paginate(10);

        return $this->paginated($soumissions);
    }
}
