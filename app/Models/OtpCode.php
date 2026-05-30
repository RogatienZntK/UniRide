<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Carbon\Carbon;

class OtpCode extends Model
{
    protected $fillable = [
        'telephone', 'code', 'used', 'attempts', 'expires_at',
    ];

    protected $casts = [
        'used'       => 'boolean',
        'expires_at' => 'datetime',
        'attempts'   => 'integer',
    ];

    public function isExpired(): bool
    {
        return $this->expires_at->isPast();
    }

    public function isValid(string $code): bool
    {
        return !$this->used
            && !$this->isExpired()
            && $this->attempts < 5
            && $this->code === $code;
    }

    public function markUsed(): void
    {
        $this->update(['used' => true]);
    }

    public function incrementAttempts(): void
    {
        $this->increment('attempts');
    }

    // Scope pour nettoyer les OTP expirés (job de nettoyage)
    public function scopeExpires($query)
    {
        return $query->where('expires_at', '<', now());
    }
}
