<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Database\Eloquent\Relations\{BelongsTo, HasMany, HasOne};
use Illuminate\Database\Eloquent\SoftDeletes;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens, HasFactory, SoftDeletes;

    protected $fillable = [
        'telephone', 'prenom', 'nom', 'photo_url',
        'universite_id', 'faculte_id', 'niveau', 'filiere', 'quartier',
        'has_moto', 'bio', 'latitude', 'longitude',
        'is_online', 'profil_public', 'localisation_temps_reel',
        'is_delegue', 'is_admin', 'profil_complete', 'otp_verified',
        'note_moyenne', 'nombre_evaluations', 'nombre_trajets',
        'fcm_token', 'last_seen_at',
    ];

    protected $hidden = [
        'fcm_token', 'is_admin',
    ];

    protected $casts = [
        'has_moto'                 => 'boolean',
        'is_online'                => 'boolean',
        'profil_public'            => 'boolean',
        'localisation_temps_reel'  => 'boolean',
        'is_delegue'               => 'boolean',
        'is_admin'                 => 'boolean',
        'profil_complete'          => 'boolean',
        'otp_verified'             => 'boolean',
        'note_moyenne'             => 'decimal:2',
        'latitude'                 => 'decimal:7',
        'longitude'                => 'decimal:7',
        'last_seen_at'             => 'datetime',
    ];

    // ── Accessors ────────────────────────────────────────────
    public function getNomCompletAttribute(): string
    {
        return trim("{$this->prenom} {$this->nom}");
    }

    public function getInitialeAttribute(): string
    {
        return strtoupper(substr($this->prenom ?? 'U', 0, 1));
    }

    // ── Relations ────────────────────────────────────────────
    public function universite(): BelongsTo
    {
        return $this->belongsTo(Universite::class);
    }

    public function faculte(): BelongsTo
    {
        return $this->belongsTo(Faculte::class);
    }

    public function trajets(): HasMany
    {
        return $this->hasMany(Trajet::class, 'conducteur_id');
    }

    public function reservations(): HasMany
    {
        return $this->hasMany(Reservation::class, 'passager_id');
    }

    public function demandesTrajets(): HasMany
    {
        return $this->hasMany(DemandeTrajet::class);
    }

    public function annonces(): HasMany
    {
        return $this->hasMany(Annonce::class, 'auteur_id');
    }

    public function confirmations(): HasMany
    {
        return $this->hasMany(ConfirmationAnnonce::class);
    }

    public function notifications(): HasMany
    {
        return $this->hasMany(Notification::class);
    }

    public function evaluationsRecues(): HasMany
    {
        return $this->hasMany(Evaluation::class, 'evalue_id');
    }

    public function evaluationsDonnees(): HasMany
    {
        return $this->hasMany(Evaluation::class, 'evaluateur_id');
    }

    // ── Scopes ───────────────────────────────────────────────
    public function scopeAines($query)
    {
        return $query->whereIn('niveau', ['L3', 'Master 1', 'Master 2', 'Doctorat']);
    }

    public function scopeAvecMoto($query)
    {
        return $query->where('has_moto', true);
    }

    public function scopeDesFaculte($query, int $faculteId)
    {
        return $query->where('faculte_id', $faculteId);
    }

    public function scopeEnLigne($query)
    {
        return $query->where('is_online', true);
    }

    public function scopePublic($query)
    {
        return $query->where('profil_public', true);
    }

    // ── Helpers ──────────────────────────────────────────────
    public function recalculerNote(): void
    {
        $stats = $this->evaluationsRecues()
            ->selectRaw('AVG(note) as moyenne, COUNT(*) as total')
            ->first();

        $this->update([
            'note_moyenne'        => round($stats->moyenne ?? 0, 2),
            'nombre_evaluations'  => $stats->total ?? 0,
        ]);
    }

    public function distanceKm(float $lat, float $lng): float
    {
        if (!$this->latitude || !$this->longitude) return 9999;

        $earthRadius = 6371;
        $dLat = deg2rad($lat - $this->latitude);
        $dLng = deg2rad($lng - $this->longitude);

        $a = sin($dLat / 2) ** 2
            + cos(deg2rad($this->latitude)) * cos(deg2rad($lat)) * sin($dLng / 2) ** 2;

        return $earthRadius * 2 * asin(sqrt($a));
    }
}
