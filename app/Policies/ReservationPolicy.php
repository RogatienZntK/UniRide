<?php

namespace App\Policies;

use App\Models\{Reservation, User};

class ReservationPolicy
{
    public function view(User $user, Reservation $reservation): bool
    {
        return $reservation->passager_id === $user->id
            || $reservation->trajet->conducteur_id === $user->id
            || $user->is_admin;
    }
}
