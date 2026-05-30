<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\{BelongsTo, HasMany};

class Faculte extends Model
{
    protected $fillable = ['universite_id', 'nom', 'code'];

    public function universite(): BelongsTo
    {
        return $this->belongsTo(Universite::class);
    }

    public function users(): HasMany
    {
        return $this->hasMany(User::class);
    }

    public function annonces(): HasMany
    {
        return $this->hasMany(Annonce::class);
    }

    public function ressources(): HasMany
    {
        return $this->hasMany(Ressource::class);
    }
}
