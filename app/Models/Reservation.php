<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\{BelongsTo, HasOne};
use App\Enums\StatutReservation;

class Reservation extends Model
{
    protected $fillable = [
        'trajet_id', 'passager_id', 'statut',
        'places_reservees', 'montant_fcfa', 'mode_paiement',
        'confirme_at', 'annule_at', 'raison_annulation',
    ];

    protected $casts = [
        'statut'          => StatutReservation::class,
        'places_reservees'=> 'integer',
        'montant_fcfa'    => 'integer',
        'confirme_at'     => 'datetime',
        'annule_at'       => 'datetime',
    ];

    public function trajet(): BelongsTo
    {
        return $this->belongsTo(Trajet::class);
    }

    public function passager(): BelongsTo
    {
        return $this->belongsTo(User::class, 'passager_id');
    }

    public function evaluation(): HasOne
    {
        return $this->hasOne(Evaluation::class);
    }

    public function scopeActives($query)
    {
        return $query->whereNotIn('statut', [StatutReservation::ANNULEE]);
    }

    public function peutEtreAnnulee(): bool
    {
        return in_array($this->statut, [
            StatutReservation::EN_ATTENTE,
            StatutReservation::CONFIRMEE,
        ]) && $this->trajet->date_depart > now()->addMinutes(30);
    }
}
