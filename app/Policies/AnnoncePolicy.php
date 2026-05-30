<?php

namespace App\Policies;

use App\Models\{Annonce, User};

class AnnoncePolicy
{
    public function update(User $user, Annonce $annonce): bool
    {
        return $annonce->auteur_id === $user->id || $user->is_admin;
    }

    public function delete(User $user, Annonce $annonce): bool
    {
        return $annonce->auteur_id === $user->id || $user->is_admin;
    }
}
