<?php

namespace App\Http\Controllers\API\Covoiturage;

use App\Http\Controllers\Controller;
use App\Http\Requests\Covoiturage\StoreReservationRequest;
use App\Http\Resources\Covoiturage\ReservationResource;
use App\Models\{Reservation, Trajet};
use App\Services\Covoiturage\ReservationService;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class ReservationController extends Controller
{
    use ApiResponseTrait;

    public function __construct(private ReservationService $reservationService) {}

    /**
     * GET /api/v1/reservations
     */
    public function index(Request $request)
    {
        $reservations = Reservation::where('passager_id', $request->user()->id)
            ->with([
                'trajet.conducteur:id,prenom,nom,photo_url,note_moyenne',
            ])
            ->orderByDesc('created_at')
            ->paginate(15);

        return $this->paginated(
            $reservations->through(fn($r) => new ReservationResource($r))
        );
    }

    /**
     * POST /api/v1/reservations
     * Réserver un trajet.
     */
    public function store(StoreReservationRequest $request)
    {
        $trajet = Trajet::findOrFail($request->trajet_id);

        $reservation = $this->reservationService->reserver(
            $request->user(),
            $trajet,
            $request->places_reservees ?? 1
        );

        return $this->created(
            new ReservationResource($reservation),
            'Réservation effectuée. En attente de confirmation du conducteur.'
        );
    }

    /**
     * GET /api/v1/reservations/{id}
     */
    public function show(int $id)
    {
        $reservation = Reservation::with([
            'trajet.conducteur:id,prenom,nom,photo_url,telephone,note_moyenne',
            'passager:id,prenom,nom,photo_url,note_moyenne',
        ])->findOrFail($id);

        $this->authorize('view', $reservation);

        return $this->success(new ReservationResource($reservation));
    }

    /**
     * POST /api/v1/reservations/{id}/confirmer
     * Confirmer une réservation (conducteur uniquement).
     */
    public function confirmer(int $id, Request $request)
    {
        $reservation = Reservation::with('trajet')->findOrFail($id);
        $updated = $this->reservationService->confirmer($reservation, $request->user());

        return $this->success(new ReservationResource($updated), 'Réservation confirmée.');
    }

    /**
     * POST /api/v1/reservations/{id}/annuler
     */
    public function annuler(Request $request, int $id)
    {
        $request->validate(['raison' => 'nullable|string|max:500']);

        $reservation = Reservation::with('trajet')->findOrFail($id);
        $updated = $this->reservationService->annuler(
            $reservation,
            $request->user(),
            $request->raison ?? ''
        );

        return $this->success(new ReservationResource($updated), 'Réservation annulée.');
    }
}
