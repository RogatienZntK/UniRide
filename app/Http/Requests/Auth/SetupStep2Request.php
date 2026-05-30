<?php

namespace App\Http\Requests\Auth;

use Illuminate\Foundation\Http\FormRequest;

class SetupStep2Request extends FormRequest
{
    public function authorize(): bool { return true; }

    public function rules(): array
    {
        return [
            'universite_id' => ['required', 'exists:universites,id'],
            'faculte_id'    => ['required', 'exists:facultes,id'],
            'niveau'        => ['required', 'in:L1,L2,L3,Master 1,Master 2,Doctorat'],
            'filiere'       => ['required', 'string', 'max:100'],
            'quartier'      => ['required', 'string', 'max:100'],
            'has_moto'      => ['required', 'boolean'],
            'bio'           => ['nullable', 'string', 'max:500'],
        ];
    }
}
