<?php

namespace App\Http\Controllers\API\Bibliotheque;

use App\Http\Controllers\Controller;
use App\Http\Resources\Bibliotheque\RessourceResource;
use App\Models\Ressource;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class RessourceController extends Controller
{
    use ApiResponseTrait;

    /**
     * GET /api/v1/ressources
     * Liste des ressources avec filtres faculté, niveau, matière.
     */
    public function index(Request $request)
    {
        $query = Ressource::with('faculte:id,nom,code')
            ->validees()
            ->orderByDesc('created_at');

        if ($request->filled('faculte_id')) {
            $query->where('faculte_id', $request->faculte_id);
        }

        if ($request->filled('niveau')) {
            $query->where('niveau', $request->niveau);
        }

        if ($request->filled('matiere')) {
            $query->where('matiere', 'LIKE', "%{$request->matiere}%");
        }

        if ($request->filled('type_fichier')) {
            $query->where('type_fichier', $request->type_fichier);
        }

        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('titre', 'LIKE', "%{$search}%")
                  ->orWhere('matiere', 'LIKE', "%{$search}%")
                  ->orWhereJsonContains('tags', $search);
            });
        }

        $ressources = $query->paginate(20);

        return $this->paginated(
            $ressources->through(fn($r) => new RessourceResource($r))
        );
    }

    /**
     * GET /api/v1/ressources/{id}
     */
    public function show(int $id)
    {
        $ressource = Ressource::with([
            'faculte:id,nom,code',
            'soumetteur:id,prenom,nom,photo_url',
        ])->validees()->findOrFail($id);

        // Incrémenter le compteur de téléchargements
        $ressource->increment('nb_telechargements');

        return $this->success(new RessourceResource($ressource));
    }
}
