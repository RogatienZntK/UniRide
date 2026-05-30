<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\{BelongsTo, HasMany};
use Illuminate\Database\Eloquent\SoftDeletes;
use App\Enums\TypeAnnonce;

class Annonce extends Model
{
    use SoftDeletes;

    protected $fillable = [
        'auteur_id', 'faculte_id', 'titre', 'contenu',
        'type', 'piece_jointe_url', 'audience_large',
        'is_published', 'is_flagged', 'nb_confirmations', 'nb_commentaires',
    ];

    protected $casts = [
        'type'           => TypeAnnonce::class,
        'audience_large' => 'boolean',
        'is_published'   => 'boolean',
        'is_flagged'     => 'boolean',
        'nb_confirmations'=> 'integer',
        'nb_commentaires' => 'integer',
    ];

    public function auteur(): BelongsTo
    {
        return $this->belongsTo(User::class, 'auteur_id');
    }

    public function faculte(): BelongsTo
    {
        return $this->belongsTo(Faculte::class);
    }

    public function confirmations(): HasMany
    {
        return $this->hasMany(ConfirmationAnnonce::class);
    }

    public function commentaires(): HasMany
    {
        return $this->hasMany(CommentaireAnnonce::class)
            ->whereNull('deleted_at')
            ->latest();
    }

    public function signalements(): HasMany
    {
        return $this->hasMany(SignalementAnnonce::class);
    }

    public function scopePubliees($query)
    {
        return $query->where('is_published', true)->where('is_flagged', false);
    }

    public function scopeDeFaculte($query, int $faculteId)
    {
        return $query->where('faculte_id', $faculteId);
    }

    public function estConfirmeeParUser(int $userId): bool
    {
        return $this->confirmations()->where('user_id', $userId)->exists();
    }
}
