<?php

namespace App\Http\Controllers\API\Etudiants;

use App\Http\Controllers\Controller;
use App\Http\Resources\Profil\EtudiantResource;
use App\Models\User;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class EtudiantController extends Controller
{
    use ApiResponseTrait;

    /**
     * GET /api/v1/etudiants
     * Liste des étudiants avec filtres.
     */
    public function index(Request $request)
    {
        $query = User::with('faculte:id,nom,code')
            ->public()
            ->whereNotNull('prenom')
            ->where('profil_complete', true);

        if ($request->filled('faculte_id')) {
            $query->where('faculte_id', $request->faculte_id);
        }

        if ($request->filled('niveau')) {
            $query->where('niveau', $request->niveau);
        }

        if ($request->filled('has_moto')) {
            $query->avecMoto();
        }

        if ($request->filled('quartier')) {
            $query->where('quartier', 'LIKE', "%{$request->quartier}%");
        }

        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('prenom', 'LIKE', "%{$search}%")
                  ->orWhere('nom', 'LIKE', "%{$search}%")
                  ->orWhere('filiere', 'LIKE', "%{$search}%");
            });
        }

        $etudiants = $query->orderByDesc('last_seen_at')->paginate(20);

        return $this->paginated(
            $etudiants->through(fn($e) => new EtudiantResource($e))
        );
    }

    /**
     * GET /api/v1/etudiants/{id}
     */
    public function show(int $id)
    {
        $etudiant = User::with(['faculte:id,nom,code', 'universite:id,nom,code'])
            ->where('profil_public', true)
            ->findOrFail($id);

        return $this->success(new EtudiantResource($etudiant));
    }
}
