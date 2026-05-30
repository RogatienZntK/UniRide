<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class DemandeTrajet extends Model
{
    protected $fillable = [
        'user_id', 'point_depart', 'destination',
        'heure_preferee', 'flexibilite_minutes', 'jours', 'active',
    ];

    protected $casts = [
        'jours'                => 'array',
        'active'               => 'boolean',
        'flexibilite_minutes'  => 'integer',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function scopeActives($query)
    {
        return $query->where('active', true);
    }

    // Trouver des demandes similaires pour un trajet donné
    public static function similaires(string $depart, string $destination): \Illuminate\Database\Eloquent\Collection
    {
        return static::where('active', true)
            ->where(function ($q) use ($depart, $destination) {
                $q->where('point_depart', 'LIKE', "%{$depart}%")
                  ->orWhere('destination', 'LIKE', "%{$destination}%");
            })
            ->with('user:id,prenom,nom,photo_url,faculte_id,niveau')
            ->latest()
            ->take(10)
            ->get();
    }
}
