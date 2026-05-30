<?php

namespace App\Http\Controllers\API\Annonces;

use App\Http\Controllers\Controller;
use App\Models\Annonce;
use App\Services\Annonces\AnnonceService;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class ConfirmationController extends Controller
{
    use ApiResponseTrait;

    public function __construct(private AnnonceService $annonceService) {}

    /**
     * POST /api/v1/annonces/{id}/confirmer  → toggle
     */
    public function confirmer(int $annonceId, Request $request)
    {
        $annonce = Annonce::findOrFail($annonceId);
        $result  = $this->annonceService->toggleConfirmation($annonce, $request->user());

        $msg = $result['confirme'] ? 'Confirmation enregistrée.' : 'Confirmation retirée.';
        return $this->success($result, $msg);
    }

    /**
     * DELETE /api/v1/annonces/{id}/confirmer
     */
    public function retirer(int $annonceId, Request $request)
    {
        $annonce = Annonce::findOrFail($annonceId);
        $annonce->confirmations()->where('user_id', $request->user()->id)->delete();
        $annonce->decrement('nb_confirmations');

        return $this->success(['nb_confirmations' => $annonce->fresh()->nb_confirmations], 'Confirmation retirée.');
    }
}
