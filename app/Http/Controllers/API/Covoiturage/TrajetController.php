<?php

namespace App\Http\Controllers\API\Covoiturage;

use App\Http\Controllers\Controller;
use App\Http\Requests\Covoiturage\StoreTrajetRequest;
use App\Http\Resources\Covoiturage\TrajetResource;
use App\Models\Trajet;
use App\Services\Covoiturage\TrajetService;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class TrajetController extends Controller
{
    use ApiResponseTrait;

    public function __construct(private TrajetService $trajetService) {}

    /**
     * GET /api/v1/trajets
     * Liste des trajets disponibles avec filtres.
     */
    public function index(Request $request)
    {
        $filtres = $request->only([
            'faculte_id', 'type_vehicule', 'lat', 'lng',
            'rayon', 'date', 'places', 'per_page',
        ]);

        $trajets = $this->trajetService->lister($filtres);

        return $this->paginated(
            $trajets->through(fn($t) => new TrajetResource($t))
        );
    }

    /**
     * POST /api/v1/trajets
     * Créer un nouveau trajet.
     */
    public function store(StoreTrajetRequest $request)
    {
        $trajet = $this->trajetService->creer($request->user(), $request->validated());

        return $this->created(new TrajetResource($trajet), 'Trajet publié avec succès.');
    }

    /**
     * GET /api/v1/trajets/{id}
     */
    public function show(int $id)
    {
        $trajet = Trajet::with([
            'conducteur:id,prenom,nom,photo_url,note_moyenne,nombre_evaluations,faculte_id,quartier,is_delegue',
            'reservationsActives.passager:id,prenom,nom,photo_url',
        ])->findOrFail($id);

        return $this->success(new TrajetResource($trajet));
    }

    /**
     * PUT /api/v1/trajets/{id}
     * Modifier un trajet (uniquement avant réservations).
     */
    public function update(StoreTrajetRequest $request, int $id)
    {
        $trajet = Trajet::findOrFail($id);

        $this->authorize('update', $trajet);

        if ($trajet->reservationsActives()->count() > 0) {
            return $this->error('Impossible de modifier un trajet avec des réservations actives.', 422);
        }

        $trajet->update($request->validated());

        return $this->success(new TrajetResource($trajet->fresh('conducteur')), 'Trajet mis à jour.');
    }

    /**
     * DELETE /api/v1/trajets/{id}
     */
    public function destroy(int $id)
    {
        $trajet = Trajet::findOrFail($id);
        $this->authorize('delete', $trajet);

        $this->trajetService->annuler($trajet, 'Trajet supprimé par le conducteur.');
        $trajet->delete();

        return $this->success(null, 'Trajet supprimé.');
    }

    /**
     * GET /api/v1/trajets/mes-trajets
     * Trajets du conducteur connecté.
     */
    public function mesTrajets(Request $request)
    {
        $trajets = Trajet::where('conducteur_id', $request->user()->id)
            ->with('reservationsActives.passager:id,prenom,nom,photo_url')
            ->withCount('reservationsActives')
            ->orderByDesc('date_depart')
            ->paginate(10);

        return $this->paginated(
            $trajets->through(fn($t) => new TrajetResource($t))
        );
    }

    /**
     * GET /api/v1/trajets/proches
     * Trajets proches géographiquement.
     */
    public function proches(Request $request)
    {
        $request->validate([
            'lat' => 'required|numeric',
            'lng' => 'required|numeric',
        ]);

        $trajets = $this->trajetService->proches(
            $request->lat,
            $request->lng
        );

        return $this->success(TrajetResource::collection($trajets));
    }

    /**
     * POST /api/v1/trajets/{id}/annuler
     */
    public function annuler(Request $request, int $id)
    {
        $trajet = Trajet::findOrFail($id);
        $this->authorize('update', $trajet);

        $this->trajetService->annuler($trajet, $request->raison ?? '');

        return $this->success(null, 'Trajet annulé.');
    }
}
