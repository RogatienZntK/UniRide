<?php

namespace App\Policies;

use App\Models\{Trajet, User};

class TrajetPolicy
{
    public function update(User $user, Trajet $trajet): bool
    {
        return $trajet->conducteur_id === $user->id;
    }

    public function delete(User $user, Trajet $trajet): bool
    {
        return $trajet->conducteur_id === $user->id || $user->is_admin;
    }
}
