<?php

namespace App\Http\Requests\Profil;

use Illuminate\Foundation\Http\FormRequest;

class UpdateProfilRequest extends FormRequest
{
    public function authorize(): bool { return true; }

    public function rules(): array
    {
        return [
            'prenom'        => ['sometimes', 'string', 'max:80'],
            'nom'           => ['sometimes', 'string', 'max:80'],
            'filiere'       => ['sometimes', 'string', 'max:100'],
            'quartier'      => ['sometimes', 'string', 'max:100'],
            'bio'           => ['nullable', 'string', 'max:500'],
            'has_moto'      => ['sometimes', 'boolean'],
            'niveau'        => ['sometimes', 'in:L1,L2,L3,Master 1,Master 2,Doctorat'],
            'faculte_id'    => ['sometimes', 'exists:facultes,id'],
        ];
    }
}
