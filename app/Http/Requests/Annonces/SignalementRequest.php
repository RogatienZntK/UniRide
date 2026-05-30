<?php

namespace App\Http\Requests\Annonces;

use Illuminate\Foundation\Http\FormRequest;

class SignalementRequest extends FormRequest
{
    public function authorize(): bool { return true; }

    public function rules(): array
    {
        return [
            'raison' => ['required', 'string', 'in:fausse_info,contenu_inapproprie,spam,autre'],
        ];
    }
}
