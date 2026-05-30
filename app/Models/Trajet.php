<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\{BelongsTo, HasMany};
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Enums\StatutTrajet;

class Trajet extends Model
{
    use SoftDeletes;

    protected $fillable = [
        'conducteur_id', 'point_depart', 'depart_lat', 'depart_lng',
        'destination', 'dest_lat', 'dest_lng', 'date_depart',
        'heure_arrivee_estimee', 'places_totales', 'places_disponibles',
        'prix_fcfa', 'type_vehicule', 'description_vehicule',
        'statut', 'recurrent', 'jours_recurrence',
    ];

    protected $casts = [
        'date_depart'       => 'datetime',
        'depart_lat'        => 'decimal:7',
        'depart_lng'        => 'decimal:7',
        'dest_lat'          => 'decimal:7',
        'dest_lng'          => 'decimal:7',
        'places_totales'    => 'integer',
        'places_disponibles'=> 'integer',
        'prix_fcfa'         => 'integer',
        'recurrent'         => 'boolean',
        'jours_recurrence'  => 'array',
        'statut'            => StatutTrajet::class,
    ];

    // ── Relations ────────────────────────────────────────────
    public function conducteur(): BelongsTo
    {
        return $this->belongsTo(User::class, 'conducteur_id');
    }

    public function reservations(): HasMany
    {
        return $this->hasMany(Reservation::class);
    }

    public function reservationsActives(): HasMany
    {
        return $this->hasMany(Reservation::class)
            ->whereNotIn('statut', ['annulee']);
    }

    // ── Scopes ───────────────────────────────────────────────
    public function scopeActifs($query)
    {
        return $query->where('statut', StatutTrajet::ACTIF)
            ->where('date_depart', '>', now())
            ->where('places_disponibles', '>', 0);
    }

    public function scopeAvecPlaces($query, int $nb = 1)
    {
        return $query->where('places_disponibles', '>=', $nb);
    }

    public function scopeProches($query, float $lat, float $lng, float $rayonKm = 10)
    {
        return $query->whereRaw(
            '(6371 * acos(cos(radians(?)) * cos(radians(depart_lat))
            * cos(radians(depart_lng) - radians(?))
            + sin(radians(?)) * sin(radians(depart_lat)))) < ?',
            [$lat, $lng, $lat, $rayonKm]
        );
    }

    public function scopeDuJour($query)
    {
        return $query->whereDate('date_depart', today());
    }

    // ── Helpers ──────────────────────────────────────────────
    public function estComplet(): bool
    {
        return $this->places_disponibles === 0;
    }

    public function reserverPlaces(int $nb = 1): void
    {
        $this->decrement('places_disponibles', $nb);

        if ($this->places_disponibles <= 0) {
            $this->update(['statut' => StatutTrajet::COMPLET]);
        }
    }

    public function libererPlaces(int $nb = 1): void
    {
        $this->increment('places_disponibles', $nb);

        if ($this->statut === StatutTrajet::COMPLET) {
            $this->update(['statut' => StatutTrajet::ACTIF]);
        }
    }
}
