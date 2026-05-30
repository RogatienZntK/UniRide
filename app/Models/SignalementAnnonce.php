<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class SignalementAnnonce extends Model
{
    protected $fillable = ['annonce_id', 'user_id', 'raison'];

    public function annonce(): BelongsTo
    {
        return $this->belongsTo(Annonce::class);
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }
}
