<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\SoftDeletes;

class Ressource extends Model
{
    use SoftDeletes;

    protected $fillable = [
        'soumis_par', 'faculte_id', 'titre', 'matiere',
        'niveau', 'drive_url', 'type_fichier',
        'tags', 'description', 'validated', 'nb_telechargements',
    ];

    protected $casts = [
        'tags'              => 'array',
        'validated'         => 'boolean',
        'nb_telechargements'=> 'integer',
    ];

    public function soumetteur(): BelongsTo
    {
        return $this->belongsTo(User::class, 'soumis_par');
    }

    public function faculte(): BelongsTo
    {
        return $this->belongsTo(Faculte::class);
    }

    public function scopeValidees($query)
    {
        return $query->where('validated', true);
    }

    public function scopeDeFaculte($query, int $faculteId)
    {
        return $query->where('faculte_id', $faculteId);
    }

    public function scopeDeNiveau($query, string $niveau)
    {
        return $query->where('niveau', $niveau);
    }

    public function scopeDeMatiere($query, string $matiere)
    {
        return $query->where('matiere', 'LIKE', "%{$matiere}%");
    }
}
