<?php

namespace App\Http\Requests\Annonces;

use Illuminate\Foundation\Http\FormRequest;

class StoreAnnonceRequest extends FormRequest
{
    public function authorize(): bool { return true; }

    public function rules(): array
    {
        return [
            'titre'          => ['required', 'string', 'max:200'],
            'contenu'        => ['required', 'string', 'max:5000'],
            'type'           => ['required', 'in:urgent,evenement,info,cours,examen,resultats,bourse'],
            'faculte_id'     => ['nullable', 'exists:facultes,id'],
            'audience_large' => ['nullable', 'boolean'],
            'piece_jointe'   => ['nullable', 'file', 'mimes:pdf,jpg,jpeg,png', 'max:10240'],
        ];
    }
}
