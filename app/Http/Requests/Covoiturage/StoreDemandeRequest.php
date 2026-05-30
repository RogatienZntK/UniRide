<?php

namespace App\Http\Requests\Covoiturage;

use Illuminate\Foundation\Http\FormRequest;

class StoreDemandeRequest extends FormRequest
{
    public function authorize(): bool { return true; }

    public function rules(): array
    {
        return [
            'point_depart'         => ['required', 'string', 'max:200'],
            'destination'          => ['required', 'string', 'max:200'],
            'heure_preferee'       => ['nullable', 'date_format:H:i'],
            'flexibilite_minutes'  => ['nullable', 'integer', 'in:15,30,60'],
            'jours'                => ['nullable', 'array'],
            'jours.*'              => ['in:Lun,Mar,Mer,Jeu,Ven,Sam,Dim'],
        ];
    }
}
