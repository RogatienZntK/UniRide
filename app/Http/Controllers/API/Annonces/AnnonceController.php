<?php

namespace App\Http\Controllers\API\Annonces;

use App\Http\Controllers\Controller;
use App\Http\Requests\Annonces\StoreAnnonceRequest;
use App\Http\Requests\Annonces\SignalementRequest;
use App\Http\Resources\Annonces\AnnonceResource;
use App\Models\Annonce;
use App\Services\Annonces\AnnonceService;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use OpenApi\Attributes as OA;

class AnnonceController extends Controller
{
    use ApiResponseTrait;

    public function __construct(private AnnonceService $annonceService) {}

    #[OA\Get(
        path: "/api/v1/annonces",
        summary: "Liste des annonces (fil d'actualité)",
        description: "Retourne les annonces publiées, filtrées par faculté, type, ou recherche textuelle.",
        tags: ["Annonces"],
        parameters: [
            new OA\Parameter(name: "faculte_id", in: "query", required: false, description: "Filtrer par faculté", schema: new OA\Schema(type: "integer")),
            new OA\Parameter(name: "type", in: "query", required: false, description: "Filtrer par type", schema: new OA\Schema(type: "string", enum: ["urgent", "evenement", "info", "cours", "examen", "resultats", "bourse"])),
            new OA\Parameter(name: "search", in: "query", required: false, description: "Recherche dans le titre et le contenu", schema: new OA\Schema(type: "string")),
        ],
        responses: [
            new OA\Response(response: 200, description: "Liste paginée des annonces", content: new OA\JsonContent(ref: "#/components/schemas/ApiPaginatedResponse")),
        ]
    )]
    public function index(Request $request)
    {
        $query = Annonce::with([
                'auteur:id,prenom,nom,photo_url,is_delegue,faculte_id',
                'faculte:id,nom,code',
            ])
            ->publiees()
            ->orderByDesc('created_at');

        if ($request->filled('faculte_id')) {
            $query->where(function ($q) use ($request) {
                $q->where('faculte_id', $request->faculte_id)
                  ->orWhere('audience_large', true);
            });
        }

        if ($request->filled('type')) {
            $query->where('type', $request->type);
        }

        if ($request->filled('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('titre', 'LIKE', "%{$search}%")
                  ->orWhere('contenu', 'LIKE', "%{$search}%");
            });
        }

        $annonces = $query->paginate(20);
        $userId = $request->user()->id;

        $annonces->getCollection()->transform(function ($annonce) use ($userId) {
            $annonce->user_a_confirme = $annonce->estConfirmeeParUser($userId);
            return $annonce;
        });

        return $this->paginated(
            $annonces->through(fn($a) => new AnnonceResource($a))
        );
    }

    #[OA\Post(
        path: "/api/v1/annonces",
        summary: "Publier une annonce",
        description: "Crée une nouvelle annonce. Réservé aux délégués vérifiés.",
        tags: ["Annonces"],
        requestBody: new OA\RequestBody(
            required: true,
            content: new OA\MediaType(mediaType: "multipart/form-data", schema: new OA\Schema(properties: [
                new OA\Property(property: "titre", type: "string", maxLength: 200, example: "Vente de livres L1"),
                new OA\Property(property: "contenu", type: "string", maxLength: 5000, example: "Je vends mes livres de l'année dernière..."),
                new OA\Property(property: "type", type: "string", enum: ["urgent", "evenement", "info", "cours", "examen", "resultats", "bourse"], example: "info"),
                new OA\Property(property: "faculte_id", type: "integer", nullable: true, example: 1),
                new OA\Property(property: "audience_large", type: "boolean", nullable: true, example: false),
                new OA\Property(property: "piece_jointe", type: "string", format: "binary", nullable: true),
            ]))
        ),
        responses: [
            new OA\Response(response: 201, description: "Annonce créée", content: new OA\JsonContent(ref: "#/components/schemas/ApiSuccess")),
            new OA\Response(response: 403, description: "Non autorisé (pas délégué)"),
            new OA\Response(response: 422, description: "Données invalides"),
        ]
    )]
    public function store(StoreAnnonceRequest $request)
    {
        $data = $request->validated();

        if ($request->hasFile('piece_jointe')) {
            $data['piece_jointe_url'] = $request->file('piece_jointe')
                ->store('annonces/pieces-jointes', 'public');
        }

        $annonce = $this->annonceService->creer($request->user(), $data);

        return $this->created(new AnnonceResource($annonce), 'Annonce publiée.');
    }

    #[OA\Get(
        path: "/api/v1/annonces/{id}",
        summary: "Détail d'une annonce",
        tags: ["Annonces"],
        parameters: [
            new OA\Parameter(name: "id", in: "path", required: true, description: "ID de l'annonce", schema: new OA\Schema(type: "integer")),
        ],
        responses: [
            new OA\Response(response: 200, description: "Détail de l'annonce", content: new OA\JsonContent(ref: "#/components/schemas/Annonce")),
            new OA\Response(response: 404, description: "Annonce introuvable"),
        ]
    )]
    public function show(int $id, Request $request)
    {
        $annonce = Annonce::with([
                'auteur:id,prenom,nom,photo_url,is_delegue,faculte_id',
                'faculte:id,nom,code',
                'confirmations.user:id,prenom,nom,photo_url',
            ])
            ->publiees()
            ->findOrFail($id);

        $annonce->user_a_confirme = $annonce->estConfirmeeParUser($request->user()->id);

        return $this->success(new AnnonceResource($annonce));
    }

    #[OA\Put(
        path: "/api/v1/annonces/{id}",
        summary: "Modifier une annonce",
        description: "Modifie une annonce existante. Seul l'auteur peut modifier.",
        tags: ["Annonces"],
        parameters: [
            new OA\Parameter(name: "id", in: "path", required: true, schema: new OA\Schema(type: "integer")),
        ],
        requestBody: new OA\RequestBody(
            required: true,
            content: new OA\JsonContent(properties: [
                new OA\Property(property: "titre", type: "string", maxLength: 200),
                new OA\Property(property: "contenu", type: "string", maxLength: 5000),
                new OA\Property(property: "type", type: "string", enum: ["urgent", "evenement", "info", "cours", "examen", "resultats", "bourse"]),
                new OA\Property(property: "faculte_id", type: "integer", nullable: true),
                new OA\Property(property: "audience_large", type: "boolean", nullable: true),
            ])
        ),
        responses: [
            new OA\Response(response: 200, description: "Annonce mise à jour"),
            new OA\Response(response: 403, description: "Non autorisé"),
            new OA\Response(response: 404, description: "Annonce introuvable"),
        ]
    )]
    public function update(StoreAnnonceRequest $request, int $id)
    {
        $annonce = Annonce::findOrFail($id);
        $this->authorize('update', $annonce);

        $annonce->update($request->validated());

        return $this->success(new AnnonceResource($annonce->fresh('auteur', 'faculte')), 'Annonce mise à jour.');
    }

    #[OA\Delete(
        path: "/api/v1/annonces/{id}",
        summary: "Supprimer une annonce",
        tags: ["Annonces"],
        parameters: [
            new OA\Parameter(name: "id", in: "path", required: true, schema: new OA\Schema(type: "integer")),
        ],
        responses: [
            new OA\Response(response: 200, description: "Annonce supprimée"),
            new OA\Response(response: 403, description: "Non autorisé"),
            new OA\Response(response: 404, description: "Annonce introuvable"),
        ]
    )]
    public function destroy(int $id, Request $request)
    {
        $annonce = Annonce::findOrFail($id);
        $this->authorize('delete', $annonce);

        if ($annonce->piece_jointe_url) {
            Storage::disk('public')->delete($annonce->piece_jointe_url);
        }

        $annonce->delete();

        return $this->success(null, 'Annonce supprimée.');
    }

    #[OA\Post(
        path: "/api/v1/annonces/{id}/signaler",
        summary: "Signaler une annonce",
        description: "Signaler une annonce comme inappropriée.",
        tags: ["Annonces"],
        parameters: [
            new OA\Parameter(name: "id", in: "path", required: true, schema: new OA\Schema(type: "integer")),
        ],
        requestBody: new OA\RequestBody(
            required: true,
            content: new OA\JsonContent(properties: [
                new OA\Property(property: "raison", type: "string", enum: ["fausse_info", "contenu_inapproprie", "spam", "autre"]),
            ])
        ),
        responses: [
            new OA\Response(response: 200, description: "Signalement enregistré"),
            new OA\Response(response: 404, description: "Annonce introuvable"),
        ]
    )]
    public function signaler(int $id, SignalementRequest $request)
    {
        $annonce = Annonce::findOrFail($id);
        $this->annonceService->signaler($annonce, $request->user(), $request->raison);

        return $this->success(null, 'Signalement enregistré. Merci pour votre vigilance.');
    }
}
