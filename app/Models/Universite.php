<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Universite extends Model
{
    protected $fillable = ['nom', 'code', 'ville'];

    public function facultes(): HasMany
    {
        return $this->hasMany(Faculte::class);
    }

    public function users(): HasMany
    {
        return $this->hasMany(User::class);
    }
}
