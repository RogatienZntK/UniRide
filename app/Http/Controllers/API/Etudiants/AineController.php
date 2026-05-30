<?php

namespace App\Http\Controllers\API\Etudiants;

use App\Http\Controllers\Controller;
use App\Http\Resources\Profil\EtudiantResource;
use App\Models\User;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class AineController extends Controller
{
    use ApiResponseTrait;

    /**
     * GET /api/v1/etudiants/aines
     * Rechercher des aînés (L3, Master, Doctorat).
     */
    public function index(Request $request)
    {
        $query = User::with('faculte:id,nom,code')
            ->public()
            ->aines()
            ->where('profil_complete', true)
            ->orderByDesc('note_moyenne');

        if ($request->filled('faculte_id')) {
            $query->where('faculte_id', $request->faculte_id);
        }

        if ($request->filled('filiere')) {
            $query->where('filiere', 'LIKE', "%{$request->filiere}%");
        }

        if ($request->filled('niveau')) {
            $query->where('niveau', $request->niveau);
        }

        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('prenom', 'LIKE', "%{$search}%")
                  ->orWhere('nom', 'LIKE', "%{$search}%")
                  ->orWhere('filiere', 'LIKE', "%{$search}%")
                  ->orWhere('quartier', 'LIKE', "%{$search}%");
            });
        }

        $aines = $query->paginate(15);

        return $this->paginated(
            $aines->through(fn($a) => new EtudiantResource($a))
        );
    }
}
