<?php

namespace App\Http\Requests\Profil;

use Illuminate\Foundation\Http\FormRequest;

class UpdateParametresRequest extends FormRequest
{
    public function authorize(): bool { return true; }

    public function rules(): array
    {
        return [
            'profil_public'           => ['required', 'boolean'],
            'localisation_temps_reel' => ['required', 'boolean'],
            'has_moto'                => ['sometimes', 'boolean'],
        ];
    }
}
