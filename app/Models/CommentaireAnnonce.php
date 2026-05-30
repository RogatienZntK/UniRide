<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\SoftDeletes;

class CommentaireAnnonce extends Model
{
    use SoftDeletes;

    protected $fillable = ['annonce_id', 'user_id', 'contenu'];

    public function annonce(): BelongsTo
    {
        return $this->belongsTo(Annonce::class);
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }
}
