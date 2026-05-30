<?php

namespace App\Http\Controllers\API\Admin;

use App\Http\Controllers\Controller;
use App\Models\{Ressource, SoumissionRessource};
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class AdminRessourceController extends Controller
{
    use ApiResponseTrait;

    /**
     * GET /api/v1/admin/soumissions
     */
    public function soumissions(Request $request)
    {
        $soumissions = SoumissionRessource::with([
                'user:id,prenom,nom,telephone',
                'faculte:id,nom',
            ])
            ->when($request->statut, fn($q) => $q->where('statut', $request->statut))
            ->orderByDesc('created_at')
            ->paginate(20);

        return $this->paginated($soumissions);
    }

    /**
     * POST /api/v1/admin/soumissions/{id}/approuver
     */
    public function approuver(int $id)
    {
        $soumission = SoumissionRessource::findOrFail($id);

        // Créer la ressource validée
        $ressource = Ressource::create([
            'soumis_par'  => $soumission->user_id,
            'faculte_id'  => $soumission->faculte_id,
            'titre'       => $soumission->titre,
            'matiere'     => $soumission->matiere,
            'niveau'      => $soumission->niveau,
            'drive_url'   => $soumission->drive_url,
            'validated'   => true,
        ]);

        $soumission->update(['statut' => 'approuvee']);

        // Notifier le soumetteur
        \App\Models\Notification::envoyer(
            $soumission->user_id,
            'Ressource approuvée ✓',
            "Votre ressource \"{$soumission->titre}\" a été approuvée et est maintenant disponible.",
            'ressource_approuvee',
            ['ressource_id' => $ressource->id]
        );

        return $this->success($ressource, 'Ressource approuvée et publiée.');
    }

    /**
     * POST /api/v1/admin/soumissions/{id}/rejeter
     */
    public function rejeter(int $id, Request $request)
    {
        $request->validate(['commentaire' => 'required|string|max:500']);

        $soumission = SoumissionRessource::findOrFail($id);
        $soumission->update([
            'statut'            => 'rejetee',
            'commentaire_admin' => $request->commentaire,
        ]);

        \App\Models\Notification::envoyer(
            $soumission->user_id,
            'Ressource non approuvée',
            "Votre ressource \"{$soumission->titre}\" n'a pas été approuvée : {$request->commentaire}",
            'ressource_rejetee',
            []
        );

        return $this->success(null, 'Soumission rejetée.');
    }

    /**
     * POST /api/v1/admin/annonces/{id}/deflaguer
     */
    public function deflaguerAnnonce(int $id)
    {
        \App\Models\Annonce::findOrFail($id)->update(['is_flagged' => false]);
        return $this->success(null, 'Annonce restaurée.');
    }
}
