<?php

namespace App\Http\Controllers\API\Annonces;

use App\Http\Controllers\Controller;
use App\Http\Requests\Annonces\StoreCommentaireRequest;
use App\Models\{Annonce, CommentaireAnnonce};
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class CommentaireController extends Controller
{
    use ApiResponseTrait;

    /**
     * GET /api/v1/annonces/{annonceId}/commentaires
     */
    public function index(int $annonceId)
    {
        $annonce = Annonce::findOrFail($annonceId);

        $commentaires = CommentaireAnnonce::where('annonce_id', $annonce->id)
            ->with('user:id,prenom,nom,photo_url,is_delegue')
            ->orderByDesc('created_at')
            ->paginate(20);

        return $this->paginated($commentaires);
    }

    /**
     * POST /api/v1/annonces/{annonceId}/commentaires
     */
    public function store(int $annonceId, StoreCommentaireRequest $request)
    {
        $annonce = Annonce::findOrFail($annonceId);

        $commentaire = CommentaireAnnonce::create([
            'annonce_id' => $annonce->id,
            'user_id'    => $request->user()->id,
            'contenu'    => $request->contenu,
        ]);

        $annonce->increment('nb_commentaires');

        return $this->created(
            $commentaire->load('user:id,prenom,nom,photo_url'),
            'Commentaire ajouté.'
        );
    }

    /**
     * DELETE /api/v1/annonces/{annonceId}/commentaires/{id}
     */
    public function destroy(int $annonceId, int $id, Request $request)
    {
        $commentaire = CommentaireAnnonce::where('annonce_id', $annonceId)
            ->findOrFail($id);

        if ($commentaire->user_id !== $request->user()->id && !$request->user()->is_admin) {
            return $this->forbidden();
        }

        $commentaire->delete();
        Annonce::find($annonceId)?->decrement('nb_commentaires');

        return $this->success(null, 'Commentaire supprimé.');
    }
}
