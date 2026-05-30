<?php

namespace App\Http\Controllers\API\Notifications;

use App\Http\Controllers\Controller;
use App\Models\Notification;
use App\Traits\ApiResponseTrait;
use Illuminate\Http\Request;

class NotificationController extends Controller
{
    use ApiResponseTrait;

    /**
     * GET /api/v1/notifications
     */
    public function index(Request $request)
    {
        $notifications = Notification::where('user_id', $request->user()->id)
            ->orderByDesc('created_at')
            ->paginate(20);

        $nbNonLues = Notification::where('user_id', $request->user()->id)
            ->nonLues()
            ->count();

        return $this->success([
            'notifications' => $notifications,
            'nb_non_lues'   => $nbNonLues,
        ]);
    }

    /**
     * POST /api/v1/notifications/lire/{id}
     */
    public function marquerLu(int $id, Request $request)
    {
        $notif = Notification::where('user_id', $request->user()->id)->findOrFail($id);
        $notif->marquerLu();

        return $this->success(null, 'Notification marquée comme lue.');
    }

    /**
     * POST /api/v1/notifications/lire-tout
     */
    public function marquerToutLu(Request $request)
    {
        Notification::where('user_id', $request->user()->id)
            ->where('lu', false)
            ->update(['lu' => true, 'lu_at' => now()]);

        return $this->success(null, 'Toutes les notifications ont été marquées comme lues.');
    }

    /**
     * POST /api/v1/notifications/fcm-token
     * Enregistrer/mettre à jour le token FCM pour les push notifications.
     */
    public function saveFcmToken(Request $request)
    {
        $request->validate(['fcm_token' => 'required|string|max:255']);

        $request->user()->update(['fcm_token' => $request->fcm_token]);

        return $this->success(null, 'Token FCM enregistré.');
    }
}
