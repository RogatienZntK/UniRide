<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Notification extends Model
{
    protected $fillable = [
        'user_id', 'titre', 'corps', 'type', 'data', 'lu', 'lu_at',
    ];

    protected $casts = [
        'data'  => 'array',
        'lu'    => 'boolean',
        'lu_at' => 'datetime',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function scopeNonLues($query)
    {
        return $query->where('lu', false);
    }

    public function marquerLu(): void
    {
        $this->update(['lu' => true, 'lu_at' => now()]);
    }

    // Créer et envoyer une notification persistée
    public static function envoyer(int $userId, string $titre, string $corps, string $type, array $data = []): self
    {
        return static::create([
            'user_id' => $userId,
            'titre'   => $titre,
            'corps'   => $corps,
            'type'    => $type,
            'data'    => $data,
        ]);
    }
}
