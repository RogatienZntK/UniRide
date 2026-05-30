<?php

namespace App\Http\Controllers\API\Admin;

use App\Http\Controllers\Controller;
use App\Models\{User, Trajet, Annonce, Ressource, SoumissionRessource, Reservation};
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    use ApiResponseTrait;

    /**
     * GET /api/v1/admin/dashboard
     * Stats globales pour le tableau de bord admin.
     */
    public function index()
    {
        $stats = [
            'users' => [
                'total'           => User::count(),
                'this_week'       => User::where('created_at', '>=', now()->startOfWeek())->count(),
                'profil_complete' => User::where('profil_complete', true)->count(),
                'delegues'        => User::where('is_delegue', true)->count(),
            ],
            'trajets' => [
                'total'       => Trajet::count(),
                'actifs'      => Trajet::where('statut', 'actif')->count(),
                'this_week'   => Trajet::where('created_at', '>=', now()->startOfWeek())->count(),
            ],
            'reservations' => [
                'total'      => Reservation::count(),
                'confirmees' => Reservation::where('statut', 'confirmee')->count(),
                'annulees'   => Reservation::where('statut', 'annulee')->count(),
            ],
            'annonces' => [
                'total'    => Annonce::count(),
                'flaggees' => Annonce::where('is_flagged', true)->count(),
            ],
            'ressources' => [
                'total'          => Ressource::count(),
                'en_attente'     => SoumissionRessource::where('statut', 'en_attente')->count(),
            ],
        ];

        return $this->success($stats);
    }
}
