<?php

namespace App\Http\Controllers\API\Covoiturage;

use App\Http\Controllers\Controller;
use App\Http\Requests\Covoiturage\StoreEvaluationRequest;
use App\Models\{Evaluation, Reservation};
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;

class EvaluationController extends Controller
{
    use ApiResponseTrait;

    /**
     * POST /api/v1/evaluations
     * Évaluer un conducteur ou passager après un trajet.
     */
    public function store(StoreEvaluationRequest $request)
    {
        $reservation = Reservation::with(['trajet', 'passager'])->findOrFail($request->reservation_id);
        $user = $request->user();

        // Vérifier que l'user fait partie de ce trajet
        $estConducteur = $reservation->trajet->conducteur_id === $user->id;
        $estPassager   = $reservation->passager_id === $user->id;

        if (!$estConducteur && !$estPassager) {
            return $this->forbidden('Vous n\'êtes pas concerné par cette réservation.');
        }

        // L'évalué est l'opposé de l'évaluateur
        $evalueId = $estConducteur ? $reservation->passager_id : $reservation->trajet->conducteur_id;

        // Vérifier qu'il n'y a pas déjà une évaluation
        $dejaEvalue = Evaluation::where('reservation_id', $reservation->id)
            ->where('evaluateur_id', $user->id)
            ->exists();

        if ($dejaEvalue) {
            return $this->error('Vous avez déjà évalué ce trajet.', 422);
        }

        $evaluation = Evaluation::create([
            'reservation_id' => $reservation->id,
            'evaluateur_id'  => $user->id,
            'evalue_id'      => $evalueId,
            'note'           => $request->note,
            'commentaire'    => $request->commentaire,
        ]);

        // Recalculer la note moyenne de l'évalué
        $evalue = \App\Models\User::find($evalueId);
        $evalue->recalculerNote();

        return $this->created($evaluation->load('evaluateur:id,prenom,nom,photo_url'), 'Évaluation enregistrée.');
    }

    /**
     * GET /api/v1/evaluations/{userId}
     * Récupérer les évaluations d'un utilisateur.
     */
    public function byUser(int $userId)
    {
        $evaluations = Evaluation::where('evalue_id', $userId)
            ->with('evaluateur:id,prenom,nom,photo_url')
            ->orderByDesc('created_at')
            ->paginate(10);

        $moyenne = Evaluation::where('evalue_id', $userId)->avg('note');

        return $this->success([
            'evaluations' => $evaluations,
            'moyenne'     => round($moyenne ?? 0, 2),
            'total'       => $evaluations->total(),
        ]);
    }
}
