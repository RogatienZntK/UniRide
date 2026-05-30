<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Evaluation extends Model
{
    protected $fillable = [
        'reservation_id', 'evaluateur_id', 'evalue_id',
        'note', 'commentaire',
    ];

    protected $casts = [
        'note' => 'integer',
    ];

    public function reservation(): BelongsTo
    {
        return $this->belongsTo(Reservation::class);
    }

    public function evaluateur(): BelongsTo
    {
        return $this->belongsTo(User::class, 'evaluateur_id');
    }

    public function evalue(): BelongsTo
    {
        return $this->belongsTo(User::class, 'evalue_id');
    }
}
